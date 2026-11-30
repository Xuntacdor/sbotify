import 'dart:math' as math;
import 'dart:typed_data';

import 'package:audio_dsp/audio_dsp.dart';
import 'package:pitch_detection/pitch_detection.dart';
import 'package:test/test.dart';

Float32List tone(
  double frequency,
  int sampleCount, {
  int sampleRate = 44100,
  double amplitude = 0.5,
}) {
  final samples = Float32List(sampleCount);
  for (var i = 0; i < sampleCount; i++) {
    samples[i] =
        amplitude * math.sin(2 * math.pi * frequency * i / sampleRate);
  }
  return samples;
}

PcmAudioFrame frameOf(
  Float32List samples, {
  int sampleRate = 44100,
  int timestampUs = 0,
}) => PcmAudioFrame(
  samples: samples,
  sampleRate: sampleRate,
  timestampUs: timestampUs,
  sequence: 0,
);

void main() {
  group('InstrumentProfiles', () {
    test('catalog contains every supported instrument', () {
      expect(InstrumentProfiles.all.map((p) => p.id), <String>[
        'piano',
        'acoustic-guitar',
        'electric-guitar',
        'violin',
        'flute',
        'alto-saxophone',
      ]);
      expect(InstrumentProfiles.byId('piano')!.isPolyphonic, isTrue);
      expect(InstrumentProfiles.byId('violin')!.isPolyphonic, isFalse);
      expect(InstrumentProfiles.byId('nope'), isNull);
    });

    test('transposition maps between written and sounding pitch', () {
      const guitar = InstrumentProfiles.acousticGuitar;
      expect(guitar.toSoundingMidi(64), 52);
      expect(guitar.toWrittenMidi(52), 64);
    });
  });

  group('YinMonophonicEngine', () {
    late YinMonophonicEngine engine;

    setUp(() async {
      engine = YinMonophonicEngine();
      await engine.initialize(profile: InstrumentProfiles.violin);
    });

    tearDown(() => engine.dispose());

    test('recognises A4 (440 Hz) as MIDI 69', () async {
      final candidates = await engine.process(frameOf(tone(440, 4096)));
      expect(candidates, hasLength(1));
      expect(candidates.single.midi, 69);
      expect(candidates.single.frequency, closeTo(440, 1));
      expect(candidates.single.confidence, greaterThan(0.8));
    });

    test('recognises a 48 kHz frame after resampling', () async {
      final candidates = await engine.process(
        frameOf(tone(440, 4096, sampleRate: 48000), sampleRate: 48000),
      );
      expect(candidates.single.midi, 69);
      expect(candidates.single.frequency, closeTo(440, 2));
    });

    test('returns nothing for silence', () async {
      expect(await engine.process(frameOf(Float32List(4096))), isEmpty);
    });

    test('rejects pitches outside the violin range', () async {
      final candidates = await engine.process(
        frameOf(tone(40, 4096, amplitude: 0.6)),
      );
      expect(candidates, isEmpty);
    });

    test('needs the minimum number of samples first', () async {
      expect(
        await engine.process(frameOf(tone(440, 256), timestampUs: 0)),
        isEmpty,
      );
      final candidates = await engine.process(
        frameOf(tone(440, 2048), timestampUs: 10000),
      );
      expect(candidates, hasLength(1));
    });

    test('reset clears buffered audio', () async {
      await engine.process(frameOf(tone(440, 4096)));
      await engine.reset();
      expect(await engine.process(frameOf(tone(440, 256))), isEmpty);
    });
  });

  group('SpectralPolyphonicEngine', () {
    late SpectralPolyphonicEngine engine;

    setUp(() async {
      engine = SpectralPolyphonicEngine(fftSize: 8192);
      await engine.initialize(profile: InstrumentProfiles.piano);
    });

    tearDown(() => engine.dispose());

    test('detects a C major triad', () async {
      final samples = Float32List(8192);
      final c = tone(261.63, 8192, amplitude: 0.2);
      final e = tone(329.63, 8192, amplitude: 0.2);
      final g = tone(392.00, 8192, amplitude: 0.2);
      for (var i = 0; i < samples.length; i++) {
        samples[i] = c[i] + e[i] + g[i];
      }
      final candidates = await engine.process(frameOf(samples));
      final midi = candidates.map((c) => c.midi).toSet();
      expect(midi, containsAll(<int>[60, 64, 67]));
    });

    test('detects a single note', () async {
      final candidates = await engine.process(
        frameOf(tone(261.63, 8192, amplitude: 0.4)),
      );
      expect(candidates, hasLength(1));
      expect(candidates.single.midi, 60);
    });

    test('returns nothing for silence', () async {
      expect(await engine.process(frameOf(Float32List(8192))), isEmpty);
    });

    test('respects the profile polyphony limit', () async {
      final samples = Float32List(8192);
      final notes = <double>[261.63, 329.63, 392.00, 523.25, 659.26, 783.99];
      for (final frequency in notes) {
        final note = tone(frequency, 8192, amplitude: 0.12);
        for (var i = 0; i < samples.length; i++) {
          samples[i] += note[i];
        }
      }
      final candidates = await engine.process(frameOf(samples));
      expect(
        candidates.length,
        lessThanOrEqualTo(InstrumentProfiles.piano.expectedPolyphony),
      );
    });
  });

  group('NoteEventTracker', () {
    PitchCandidate candidate(
      int midi, {
      double confidence = 0.9,
      double amplitude = 0.4,
    }) => PitchCandidate(
      midi: midi,
      frequency: 440 * math.pow(2, (midi - 69) / 12).toDouble(),
      confidence: confidence,
      amplitude: amplitude,
    );

    test('debounces onsets and releases after the grace period', () {
      final tracker = NoteEventTracker(
        profile: InstrumentProfiles.flute,
        onsetDebounceUs: 30000,
        releaseGraceUs: 120000,
      );

      expect(tracker.addCandidates(<PitchCandidate>[candidate(69)], 0), isEmpty);
      expect(
        tracker.addCandidates(<PitchCandidate>[candidate(69)], 20000),
        isEmpty,
      );
      final on = tracker.addCandidates(<PitchCandidate>[candidate(69)], 35000);
      expect(on, hasLength(1));
      expect(on.single.type, NoteEventType.on);
      expect(on.single.note.midi, 69);
      expect(on.single.note.velocity, inInclusiveRange(1, 127));

      expect(
        tracker.addCandidates(<PitchCandidate>[candidate(69)], 60000),
        isEmpty,
      );
      expect(
        tracker.addCandidates(const <PitchCandidate>[], 150000),
        isEmpty,
      );
      final off = tracker.addCandidates(const <PitchCandidate>[], 200000);
      expect(off, hasLength(1));
      expect(off.single.type, NoteEventType.off);
      expect(off.single.note.offsetTimestampUs, 200000);
      expect(tracker.activeMidi, isEmpty);
    });

    test('drops a transient that never reaches the debounce', () {
      final tracker = NoteEventTracker(
        profile: InstrumentProfiles.flute,
        onsetDebounceUs: 30000,
      );
      tracker.addCandidates(<PitchCandidate>[candidate(72)], 0);
      final events = tracker.addCandidates(const <PitchCandidate>[], 200000);
      expect(events, isEmpty);
      expect(tracker.activeMidi, isEmpty);
    });

    test('ignores candidates below the confidence threshold', () {
      final tracker = NoteEventTracker(
        profile: InstrumentProfiles.flute,
        onsetDebounceUs: 0,
      );
      final events = tracker.addCandidates(
        <PitchCandidate>[candidate(69, confidence: 0.2)],
        0,
      );
      expect(events, isEmpty);
    });

    test('tracks a chord independently', () {
      final tracker = NoteEventTracker(
        profile: InstrumentProfiles.piano,
        onsetDebounceUs: 0,
      );
      final events = tracker.addCandidates(
        <PitchCandidate>[candidate(60), candidate(64), candidate(67)],
        0,
      );
      expect(events, hasLength(3));
      expect(tracker.activeMidi, <int>[60, 64, 67]);

      final release = tracker.finish(500000);
      expect(release, hasLength(3));
      expect(release.every((event) => event.type == NoteEventType.off), isTrue);
    });
  });
}
