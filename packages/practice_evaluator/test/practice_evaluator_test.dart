import 'package:practice_evaluator/practice_evaluator.dart';
import 'package:score_following/score_following.dart';
import 'package:test/test.dart';

AlignmentResult result(
  String id,
  AlignmentStatus status, {
  int measure = 1,
  int step = 0,
  double timingMs = 0,
  int? midi,
  List<int> detected = const <int>[],
  int? timestampUs,
}) => AlignmentResult(
  expectedNoteId: id,
  expectedMidi: midi,
  detectedMidiNotes: detected,
  status: status,
  confidence: 1,
  timingErrorMs: timingMs,
  currentMeasure: measure,
  stepIndex: step,
  timestampUs: timestampUs,
);

void main() {
  group('PracticeEvaluator', () {
    test('counts correct, missed and wrong notes', () {
      final evaluator = PracticeEvaluator(
        scoreTitle: 'Etude',
        expectedNotes: 4,
        startedAtUs: 1000,
      );
      evaluator
        ..addAlignment(result('a', AlignmentStatus.correct, timingMs: 20))
        ..addAlignment(result('b', AlignmentStatus.correct, timingMs: -40))
        ..addAlignment(result('c', AlignmentStatus.missed))
        ..addAlignment(
          result('d', AlignmentStatus.incorrect, detected: <int>[61]),
        );

      final summary = evaluator.summary(endedAtUs: 61000);
      expect(summary.correctNotes, 2);
      expect(summary.missedNotes, 1);
      expect(summary.incorrectNotes, 1);
      expect(summary.expectedNotes, 4);
      expect(summary.completion, closeTo(0.75, 1e-9));
      expect(summary.accuracyPercent, closeTo(40, 1e-9));
      expect(summary.score, 40);
      expect(summary.timingMeanAbsMs, closeTo(30, 1e-9));
      expect(summary.durationSeconds, closeTo(0.06, 1e-9));
    });

    test('ignores duplicate resolutions of the same expected note', () {
      final evaluator = PracticeEvaluator(
        scoreTitle: 'Duo',
        expectedNotes: 2,
      );
      expect(
        evaluator.addAlignment(result('a', AlignmentStatus.correct)),
        isTrue,
      );
      expect(
        evaluator.addAlignment(result('a', AlignmentStatus.missed)),
        isFalse,
      );
      expect(evaluator.summary().correctNotes, 1);
      expect(evaluator.summary().missedNotes, 0);
    });

    test('tracks uncertain notes and timing deviation', () {
      final evaluator = PracticeEvaluator(
        scoreTitle: 'Slow',
        expectedNotes: 2,
      );
      evaluator
        ..addAlignment(result('a', AlignmentStatus.uncertain, timingMs: 400))
        ..addAlignment(result('b', AlignmentStatus.correct, timingMs: 100));
      final summary = evaluator.summary();
      expect(summary.uncertainNotes, 1);
      expect(summary.timingMeanAbsMs, closeTo(250, 1e-9));
      expect(summary.timingStdDevMs, closeTo(150, 1e-9));
      // Half credit for uncertain notes.
      expect(summary.accuracyPercent, closeTo(75, 1e-9));
    });

    test('builds a per-measure breakdown', () {
      final evaluator = PracticeEvaluator(
        scoreTitle: 'Measures',
        expectedNotes: 5,
        expectedByMeasure: const <int, int>{1: 2, 2: 3},
      );
      evaluator
        ..addAlignment(result('a', AlignmentStatus.correct, measure: 1))
        ..addAlignment(result('b', AlignmentStatus.missed, measure: 1))
        ..addAlignment(result('c', AlignmentStatus.correct, measure: 2))
        ..addAlignment(result('d', AlignmentStatus.correct, measure: 2))
        ..addAlignment(
          result('e', AlignmentStatus.incorrect, measure: 2, detected: <int>[70]),
        );

      final measures = evaluator.summary().measureSummaries;
      expect(measures, hasLength(2));
      expect(measures[0].measureNumber, 1);
      expect(measures[0].expected, 2);
      expect(measures[0].correct, 1);
      expect(measures[0].missed, 1);
      expect(measures[0].accuracy, closeTo(0.5, 1e-9));
      expect(measures[1].measureNumber, 2);
      expect(measures[1].correct, 2);
      expect(measures[1].incorrect, 1);
    });

    test('consumes following events', () {
      final evaluator = PracticeEvaluator(
        scoreTitle: 'Events',
        expectedNotes: 2,
      );
      evaluator.addEvents(<FollowingEvent>[
        FollowingEvent(
          type: FollowingEventType.noteMatched,
          stepIndex: 0,
          measureNumber: 1,
          timestampUs: 1000,
          alignment: result('a', AlignmentStatus.correct, timestampUs: 1000),
        ),
        FollowingEvent(
          type: FollowingEventType.noteMissed,
          stepIndex: 1,
          measureNumber: 1,
          timestampUs: 2000,
          alignment: result('b', AlignmentStatus.missed, timestampUs: 2000),
        ),
        const FollowingEvent(
          type: FollowingEventType.positionChanged,
          stepIndex: 1,
          measureNumber: 1,
          timestampUs: 2000,
        ),
      ]);
      final summary = evaluator.summary(endedAtUs: 3000);
      expect(summary.startedAtUs, 1000);
      expect(summary.correctNotes, 1);
      expect(summary.missedNotes, 1);
    });

    test('reset clears the take but keeps metadata', () {
      final evaluator = PracticeEvaluator(
        scoreTitle: 'Reset',
        expectedNotes: 1,
      );
      evaluator.addAlignment(result('a', AlignmentStatus.correct));
      evaluator.reset(startedAtUs: 5000);
      expect(evaluator.hasData, isFalse);
      final summary = evaluator.summary(endedAtUs: 6000);
      expect(summary.startedAtUs, 5000);
      expect(summary.correctNotes, 0);
      expect(summary.accuracyPercent, 0);
    });

    test('serialises the summary', () {
      final evaluator = PracticeEvaluator(
        scoreTitle: 'Map',
        expectedNotes: 1,
      );
      evaluator.addAlignment(result('a', AlignmentStatus.correct));
      final map = evaluator.summary(endedAtUs: 1000).toMap();
      expect(map['scoreTitle'], 'Map');
      expect(map['correctNotes'], 1);
      expect(map['measures'], isA<List<Object?>>());
    });
  });
}
