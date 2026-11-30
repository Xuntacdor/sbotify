import 'package:music_score/music_score.dart';
import 'package:pitch_detection/pitch_detection.dart';
import 'package:score_following/score_following.dart';
import 'package:test/test.dart';

/// Builds a single-part score from chord groups, one quarter note per group.
MusicScore scoreOf(
  List<List<int>> groups, {
  double tempo = 120,
  double beatsPerGroup = 1,
}) {
  final notes = <ScoreNote>[];
  for (var group = 0; group < groups.length; group++) {
    for (var index = 0; index < groups[group].length; index++) {
      final midi = groups[group][index];
      notes.add(
        ScoreNote(
          id: 'n$group-$index',
          startBeat: group * beatsPerGroup,
          durationBeats: beatsPerGroup,
          measureNumber: 1,
          pitch: Pitch.fromMidi(midi),
          partId: 'p1',
          noteValue: NoteValue.quarter,
          isChordTone: index > 0,
        ),
      );
    }
  }
  final total = groups.length * beatsPerGroup;
  return MusicScore(
    title: 'Test',
    tempo: tempo,
    parts: <ScorePart>[
      ScorePart(
        id: 'p1',
        name: 'Part',
        measures: <ScoreMeasure>[
          ScoreMeasure(
            index: 0,
            number: 1,
            startBeat: 0,
            durationBeats: total,
            notes: notes,
          ),
        ],
      ),
    ],
  );
}

DetectedNote note(
  int midi,
  int onsetUs, {
  double confidence = 0.95,
}) => DetectedNote(
  midi: midi,
  velocity: 90,
  onsetTimestampUs: onsetUs,
  offsetTimestampUs: onsetUs + 200000,
  releaseTimestampUs: onsetUs + 150000,
  confidence: confidence,
);

ScoreFollowingEngine engineFor(
  MusicScore score, {
  FollowingConfig config = const FollowingConfig(),
}) => ScoreFollowingEngine(
  score: score,
  profile: InstrumentProfiles.piano,
  config: config,
);

void main() {
  group('ScoreFollowingEngine', () {
    test('follows a simple monophonic melody', () {
      final engine = engineFor(scoreOf(<List<int>>[
        <int>[60],
        <int>[62],
        <int>[64],
      ]));
      expect(engine.snapshot.currentStepIndex, 0);
      expect(engine.snapshot.expectedMidis, <int>[60]);

      final first = engine.onNotes(<DetectedNote>[note(60, 0)], 0);
      expect(first.any((e) => e.type == FollowingEventType.noteMatched), isTrue);
      expect(first.first.alignment!.status, AlignmentStatus.correct);
      expect(engine.snapshot.currentStepIndex, 1);

      engine.onNotes(<DetectedNote>[note(62, 500000)], 500000);
      final completed = engine.onNotes(<DetectedNote>[note(64, 1000000)], 1000000);
      expect(
        completed.any((e) => e.type == FollowingEventType.practiceCompleted),
        isTrue,
      );
      expect(engine.snapshot.isComplete, isTrue);
      expect(engine.snapshot.progress, 1);
      expect(engine.alignments, hasLength(3));
    });

    test('estimates a slower tempo instead of losing position', () {
      final engine = engineFor(
        scoreOf(<List<int>>[
          <int>[60],
          <int>[62],
          <int>[64],
          <int>[65],
        ], tempo: 120),
        config: const FollowingConfig(initialGraceBeats: 20),
      );

      engine.onNotes(<DetectedNote>[note(60, 0)], 0);
      expect(engine.tempoBpm, closeTo(120, 0.1));

      engine.onNotes(<DetectedNote>[note(62, 600000)], 600000);
      // 600 ms per beat is 100 bpm; the EMA moves towards it.
      expect(engine.tempoBpm, lessThan(120));
      engine.onNotes(<DetectedNote>[note(64, 1200000)], 1200000);
      engine.onNotes(<DetectedNote>[note(65, 1800000)], 1800000);
      expect(engine.snapshot.isComplete, isTrue);
      expect(engine.snapshot.tempoBpm, closeTo(100, 12));
    });

    test('declares missed notes after the deadline', () {
      final engine = engineFor(
        scoreOf(<List<int>>[
          <int>[60],
          <int>[62],
        ]),
        config: const FollowingConfig(
          initialGraceBeats: 0.1,
          minMissDeadlineUs: 100000,
        ),
      );

      expect(engine.tick(50000), isEmpty);
      final events = engine.tick(400000);
      expect(events.any((e) => e.type == FollowingEventType.noteMissed), isTrue);
      expect(engine.snapshot.missedNoteIds, contains('n0-0'));
      expect(engine.snapshot.currentStepIndex, 1);
      expect(engine.alignments.first.status, AlignmentStatus.missed);
    });

    test('reports a wrong note without consuming the expected note', () {
      final engine = engineFor(
        scoreOf(<List<int>>[
          <int>[60],
          <int>[62],
        ]),
        config: const FollowingConfig(initialGraceBeats: 20),
      );

      final wrong = engine.onNotes(<DetectedNote>[note(61, 0)], 0);
      expect(wrong, hasLength(1));
      expect(wrong.single.type, FollowingEventType.noteIncorrect);
      expect(wrong.single.alignment!.detectedMidiNotes, <int>[61]);
      expect(engine.snapshot.currentStepIndex, 0);
      expect(engine.snapshot.incorrectMidis, <int>[61]);

      final right = engine.onNotes(<DetectedNote>[note(60, 100000)], 100000);
      expect(right.any((e) => e.type == FollowingEventType.noteMatched), isTrue);
      expect(engine.snapshot.currentStepIndex, 1);
    });

    test('matches a chord in one batch', () {
      final engine = engineFor(scoreOf(<List<int>>[
        <int>[60, 64, 67],
        <int>[65],
      ]));
      final events = engine.onNotes(
        <DetectedNote>[note(60, 0), note(64, 0), note(67, 0)],
        0,
      );
      expect(
        events.where((e) => e.type == FollowingEventType.noteMatched),
        hasLength(3),
      );
      expect(engine.snapshot.currentStepIndex, 1);
      expect(engine.snapshot.matchedNoteIds, containsAll(<String>['n0-0', 'n0-1', 'n0-2']));
    });

    test('jumps forward when a later chord is clearly played', () {
      final engine = engineFor(
        scoreOf(<List<int>>[
          <int>[60],
          <int>[62],
          <int>[64, 67],
        ]),
        config: const FollowingConfig(initialGraceBeats: 20),
      );
      final events = engine.onNotes(
        <DetectedNote>[note(64, 500000), note(67, 500000)],
        500000,
      );
      expect(engine.snapshot.currentStepIndex, 3);
      expect(engine.snapshot.isComplete, isTrue);
      expect(
        events.where((e) => e.type == FollowingEventType.noteMissed),
        hasLength(2),
      );
    });

    test('seek and reset move the position predictably', () {
      final engine = engineFor(scoreOf(<List<int>>[
        <int>[60],
        <int>[62],
        <int>[64],
      ]));
      engine.onNotes(<DetectedNote>[note(60, 0)], 0);
      engine.seekToStep(2);
      expect(engine.snapshot.currentStepIndex, 2);
      expect(engine.snapshot.expectedMidis, <int>[64]);

      engine.reset();
      expect(engine.snapshot.currentStepIndex, 0);
      expect(engine.alignments, isEmpty);
      expect(engine.snapshot.matchedNoteIds, isEmpty);
    });

    test('restricts following to one part when asked', () {
      final score = MusicScore(
        parts: <ScorePart>[
          ScorePart(
            id: 'right',
            name: 'Right',
            measures: <ScoreMeasure>[
              ScoreMeasure(
                index: 0,
                number: 1,
                startBeat: 0,
                durationBeats: 1,
                notes: <ScoreNote>[
                  ScoreNote(
                    id: 'r0',
                    startBeat: 0,
                    durationBeats: 1,
                    measureNumber: 1,
                    pitch: Pitch.fromMidi(72),
                    partId: 'right',
                  ),
                ],
              ),
            ],
          ),
          ScorePart(
            id: 'left',
            name: 'Left',
            measures: <ScoreMeasure>[
              ScoreMeasure(
                index: 0,
                number: 1,
                startBeat: 0,
                durationBeats: 1,
                notes: <ScoreNote>[
                  ScoreNote(
                    id: 'l0',
                    startBeat: 0,
                    durationBeats: 1,
                    measureNumber: 1,
                    pitch: Pitch.fromMidi(48),
                    partId: 'left',
                  ),
                ],
              ),
            ],
          ),
        ],
      );
      final engine = ScoreFollowingEngine(
        score: score,
        profile: InstrumentProfiles.piano,
        partId: 'right',
      );
      expect(engine.steps, hasLength(1));
      expect(engine.snapshot.expectedMidis, <int>[72]);
    });

    test('handles an empty score gracefully', () {
      final engine = engineFor(MusicScore.empty());
      expect(engine.snapshot.isComplete, isTrue);
      expect(engine.tick(0), isEmpty);
      expect(engine.onNotes(<DetectedNote>[note(60, 0)], 0), isEmpty);
    });
  });
}
