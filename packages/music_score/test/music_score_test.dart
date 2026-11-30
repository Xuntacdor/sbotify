import 'package:music_score/music_score.dart';
import 'package:test/test.dart';

void main() {
  group('Pitch', () {
    test('maps middle C to MIDI 60', () {
      const pitch = Pitch(step: StepName.c, octave: 4);
      expect(pitch.midi, 60);
      expect(pitch.name, 'C4');
      expect(pitch.frequency, closeTo(261.63, 0.01));
    });

    test('applies accidentals', () {
      const cSharp = Pitch(step: StepName.c, octave: 4, alter: 1);
      expect(cSharp.midi, 61);
      expect(cSharp.name, 'C♯4');
      expect(cSharp.asciiName, 'C#4');
    });

    test('round-trips MIDI numbers through spelling', () {
      for (var midi = 21; midi <= 108; midi++) {
        expect(Pitch.fromMidi(midi).midi, midi);
        expect(Pitch.fromMidi(midi, preferFlats: true).midi, midi);
      }
    });

    test('spells black keys with flats when requested', () {
      expect(Pitch.fromMidi(61, preferFlats: true).asciiName, 'Db4');
      expect(Pitch.fromMidi(61).asciiName, 'C#4');
    });
  });

  group('pitch math', () {
    test('440 Hz is A4', () {
      expect(frequencyToMidi(440), 69);
      expect(midiToFrequency(69), closeTo(440, 0.0001));
    });

    test('261.63 Hz is C4', () {
      expect(frequencyToMidi(261.63), 60);
    });

    test('reports cents deviation', () {
      expect(centsOffPitch(440, 69), closeTo(0, 1e-9));
      expect(centsOffPitch(466.16, 70), closeTo(0, 0.5));
    });

    test('silence is not a note', () {
      expect(frequencyToMidi(0), -1);
      expect(frequencyToMidi(double.nan), -1);
    });
  });

  group('time signature', () {
    test('computes measure lengths', () {
      expect(const MusicTimeSignature(4, 4).measureLengthInQuarterNotes, 4);
      expect(const MusicTimeSignature(3, 4).measureLengthInQuarterNotes, 3);
      expect(const MusicTimeSignature(6, 8).measureLengthInQuarterNotes, 3);
    });

    test('names keys', () {
      expect(const KeySignature(fifths: 1).tonicName, 'G');
      expect(const KeySignature(fifths: -3).tonicName, 'E♭');
      expect(const KeySignature(fifths: 0, mode: 'minor').tonicName, 'A');
    });
  });

  group('ScoreStep grouping', () {
    ScoreNote note(String id, int midi, double start, {double duration = 1}) {
      return ScoreNote(
        id: id,
        pitch: Pitch.fromMidi(midi),
        startBeat: start,
        durationBeats: duration,
        measureNumber: 1,
      );
    }

    test('groups simultaneous notes into chords', () {
      final steps = buildScoreSteps([
        note('a', 60, 0),
        note('b', 64, 0),
        note('c', 67, 0),
        note('d', 72, 1),
      ]);

      expect(steps, hasLength(2));
      expect(steps.first.midis, [60, 64, 67]);
      expect(steps.last.midis, [72]);
    });

    test('excludes rests and grace notes', () {
      final rest = ScoreNote(
        id: 'r',
        startBeat: 0,
        durationBeats: 1,
        measureNumber: 1,
      );
      final grace = note('g', 62, 1).copyWith(isGrace: true);
      final steps = buildScoreSteps([rest, grace, note('a', 60, 2)]);
      expect(steps, hasLength(1));
      expect(steps.single.midis, [60]);
    });

    test('step duration is the longest note of the chord', () {
      final steps = buildScoreSteps([
        note('a', 60, 0, duration: 1),
        note('b', 64, 0, duration: 2),
      ]);
      expect(steps.single.durationBeats, 2);
    });
  });

  group('MusicScore', () {
    final part = ScorePart(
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
              pitch: const Pitch(step: StepName.c, octave: 4),
              startBeat: 0,
              durationBeats: 1,
              measureNumber: 1,
            ),
            ScoreNote(
              id: 'n2',
              pitch: const Pitch(step: StepName.e, octave: 4),
              startBeat: 1,
              durationBeats: 3,
              measureNumber: 1,
            ),
          ],
        ),
        ScoreMeasure(
          index: 1,
          number: 2,
          startBeat: 4,
          durationBeats: 4,
          notes: [
            ScoreNote(
              id: 'n3',
              pitch: const Pitch(step: StepName.g, octave: 4),
              startBeat: 4,
              durationBeats: 1,
              measureNumber: 2,
            ),
          ],
        ),
      ],
    );

    final score = MusicScore(
      title: 'Test',
      parts: [part],
      tempo: 60,
    );

    test('computes totals', () {
      expect(score.totalBeats, 8);
      expect(score.durationSeconds, 8);
      expect(score.measureCount, 2);
      expect(score.isNotEmpty, isTrue);
      expect(score.steps, hasLength(3));
    });

    test('resolves measures by beat', () {
      expect(score.measureAtBeat(0)?.number, 1);
      expect(score.measureAtBeat(3.9)?.number, 1);
      expect(score.measureAtBeat(4)?.number, 2);
    });

    test('finds nearest step', () {
      expect(score.nearestStep(0.2)?.midis, [60]);
      expect(score.nearestStep(1.4)?.midis, [64]);
      expect(score.nearestStep(99)?.midis, [67]);
    });

    test('filters steps by part', () {
      expect(score.stepsForPart('P1'), hasLength(3));
      expect(score.stepsForPart('missing'), isEmpty);
    });

    test('empty score is empty', () {
      expect(MusicScore.empty().isEmpty, isTrue);
    });
  });
}
