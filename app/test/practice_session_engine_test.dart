import 'dart:async';
import 'dart:math' as math;
import 'dart:typed_data';

import 'package:audio_capture/audio_capture.dart';
import 'package:audio_dsp/audio_dsp.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:music_score/music_score.dart';
import 'package:pitch_detection/pitch_detection.dart';
import 'package:sbotify/src/features/practice/practice_session_engine.dart';
import 'package:sbotify/src/features/practice/practice_session_state.dart';
import 'package:sbotify/src/features/score_view/score_renderer.dart';
import 'package:score_following/score_following.dart';

MusicScore _twoNoteScore({double tempo = 120}) {
  return MusicScore(
    title: 'Two notes',
    tempo: tempo,
    parts: [
      ScorePart(
        id: 'P1',
        name: 'Piano',
        measures: [
          ScoreMeasure(
            index: 0,
            number: 1,
            startBeat: 0,
            durationBeats: 4,
            notes: [
              ScoreNote(
                id: 'n1',
                pitch: Pitch.fromMidi(60),
                startBeat: 0,
                durationBeats: 1,
                measureNumber: 1,
              ),
              ScoreNote(
                id: 'n2',
                pitch: Pitch.fromMidi(64),
                startBeat: 1,
                durationBeats: 1,
                measureNumber: 1,
              ),
            ],
          ),
        ],
      ),
    ],
  );
}

PcmAudioFrame _frame({required int timestampUs, required int sequence}) {
  final samples = Float32List(1024);
  for (var i = 0; i < samples.length; i++) {
    samples[i] = 0.3 * math.sin(2 * math.pi * 440 * i / 44100);
  }
  return PcmAudioFrame(
    samples: samples,
    sampleRate: 44100,
    timestampUs: timestampUs,
    sequence: sequence,
  );
}

/// Detection stub that returns the next scripted chord for every frame.
class _ScriptedDetection implements PitchDetectionEngine {
  _ScriptedDetection(this.script);

  final List<List<int>> script;
  int _index = 0;

  @override
  InstrumentProfile? profile;

  @override
  Future<void> initialize({required InstrumentProfile profile}) async {
    this.profile = profile;
  }

  @override
  Future<List<PitchCandidate>> process(PcmAudioFrame frame) async {
    final midis = _index < script.length ? script[_index] : const <int>[];
    _index++;
    return [
      for (final midi in midis)
        PitchCandidate(
          midi: midi,
          frequency: midiToFrequency(midi),
          confidence: 1,
          amplitude: 0.5,
          timestampUs: frame.timestampUs,
        ),
    ];
  }

  @override
  Future<void> reset() async {}

  @override
  Future<void> dispose() async {}
}

PracticeSessionEngine _engine({
  required MusicScore score,
  required AudioCapture capture,
  required _ScriptedDetection detection,
}) {
  return PracticeSessionEngine(
    score: score,
    profile: InstrumentProfiles.piano,
    capture: capture,
    tickInterval: const Duration(milliseconds: 2),
    detectionFactory: (_) => detection,
    trackerFactory: (profile) =>
        NoteEventTracker(profile: profile, onsetDebounceUs: 0),
  );
}

Future<PracticeSessionResult> _waitForResult(PracticeSessionEngine engine) {
  final completer = Completer<PracticeSessionResult>();
  void listener() {
    final state = engine.value;
    final result = state.result;
    if (state.isFinished && result != null && !completer.isCompleted) {
      completer.complete(result);
    }
  }

  engine.addListener(listener);
  listener();
  return completer.future.timeout(const Duration(seconds: 5));
}

void main() {
  test('aligns a two-note score and completes the take', () async {
    final detection = _ScriptedDetection([
      [60],
      [64],
    ]);
    final capture = FakeAudioCapture(
      frames: [
        _frame(timestampUs: 0, sequence: 0),
        _frame(timestampUs: 500000, sequence: 1),
      ],
      frameDelay: const Duration(milliseconds: 5),
    );
    final engine = _engine(
      score: _twoNoteScore(),
      capture: capture,
      detection: detection,
    );
    final future = _waitForResult(engine);

    await engine.start();
    final result = await future;

    expect(result.completed, isTrue);
    expect(result.summary.correctNotes, 2);
    expect(result.summary.missedNotes, 0);
    expect(result.summary.incorrectNotes, 0);
    expect(
      result.alignments.map((alignment) => alignment.status),
      everyElement(AlignmentStatus.correct),
    );
    expect(engine.value.highlights.values, everyElement(NoteHighlight.correct));

    await engine.close();
  });

  test('declares an unplayed note missed once the deadline passes', () async {
    final detection = _ScriptedDetection([
      [60],
      <int>[],
    ]);
    final capture = FakeAudioCapture(
      frames: [
        _frame(timestampUs: 0, sequence: 0),
        _frame(timestampUs: 3000000, sequence: 1),
      ],
      frameDelay: const Duration(milliseconds: 5),
    );
    final engine = _engine(
      score: _twoNoteScore(),
      capture: capture,
      detection: detection,
    );
    final future = _waitForResult(engine);

    await engine.start();
    final result = await future;

    expect(result.completed, isTrue);
    expect(result.summary.correctNotes, 1);
    expect(result.summary.missedNotes, 1);
    expect(result.summary.expectedNotes, 2);
    expect(
      result.alignments
          .firstWhere((alignment) => alignment.expectedNoteId == 'n2')
          .status,
      AlignmentStatus.missed,
    );

    await engine.close();
  });

  test('stopping early keeps the partial result', () async {
    final detection = _ScriptedDetection([
      [60],
    ]);
    final capture = FakeAudioCapture(
      frames: [_frame(timestampUs: 0, sequence: 0)],
      frameDelay: const Duration(milliseconds: 400),
    );
    final engine = _engine(
      score: _twoNoteScore(),
      capture: capture,
      detection: detection,
    );

    await engine.start();
    await Future<void>.delayed(const Duration(milliseconds: 80));

    expect(engine.value.isRunning, isTrue);
    expect(engine.value.level, greaterThan(0));

    final result = await engine.stop();

    expect(result, isNotNull);
    expect(result!.completed, isFalse);
    expect(result.summary.correctNotes, 1);
    expect(result.summary.missedNotes, 0);
    expect(engine.value.isFinished, isTrue);

    await engine.close();
  });

  test('reports a capture failure as an error state', () async {
    final engine = PracticeSessionEngine(
      score: _twoNoteScore(),
      profile: InstrumentProfiles.piano,
      capture: _FailingCapture(),
      tickInterval: const Duration(milliseconds: 2),
      detectionFactory: (_) => _ScriptedDetection(const []),
    );

    await expectLater(engine.start(), throwsA(isA<AudioCaptureException>()));
    expect(engine.value.hasError, isTrue);
    expect(engine.value.errorMessage, contains('no microphone'));

    await engine.close();
  });
}

class _FailingCapture implements AudioCapture {
  final StreamController<AudioCaptureState> _states =
      StreamController<AudioCaptureState>.broadcast();

  @override
  AudioCaptureState get currentState => const AudioCaptureState.idle();

  @override
  Stream<AudioCaptureState> get state => _states.stream;

  @override
  Future<void> initialize() async {}

  @override
  Future<Stream<PcmAudioFrame>> start() async {
    throw const AudioCaptureException('no microphone');
  }

  @override
  Future<void> stop() async {}

  @override
  Future<void> dispose() async {
    await _states.close();
  }
}
