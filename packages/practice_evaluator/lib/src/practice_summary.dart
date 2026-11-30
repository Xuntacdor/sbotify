/// Immutable statistics for a finished or in-progress practice session.
library;

import 'package:meta/meta.dart';

/// Per-measure breakdown of a practice session.
@immutable
class MeasureSummary {
  const MeasureSummary({
    required this.measureNumber,
    required this.expected,
    required this.correct,
    required this.incorrect,
    required this.missed,
  });

  final int measureNumber;
  final int expected;
  final int correct;
  final int incorrect;
  final int missed;

  double get accuracy {
    final attempted = correct + incorrect + missed;
    return attempted == 0 ? 1 : correct / attempted;
  }

  MeasureSummary copyWith({
    int? expected,
    int? correct,
    int? incorrect,
    int? missed,
  }) {
    return MeasureSummary(
      measureNumber: measureNumber,
      expected: expected ?? this.expected,
      correct: correct ?? this.correct,
      incorrect: incorrect ?? this.incorrect,
      missed: missed ?? this.missed,
    );
  }

  @override
  String toString() =>
      'MeasureSummary(m$measureNumber, $correct/$expected correct, '
      '$incorrect wrong, $missed missed)';
}

/// Aggregated result of one practice session.
@immutable
class PracticeSummary {
  const PracticeSummary({
    required this.scoreTitle,
    required this.expectedNotes,
    required this.correctNotes,
    required this.uncertainNotes,
    required this.missedNotes,
    required this.incorrectNotes,
    required this.startedAtUs,
    required this.endedAtUs,
    required this.timingMeanAbsMs,
    required this.timingStdDevMs,
    required this.measureSummaries,
    this.partId,
  });

  final String scoreTitle;
  final String? partId;

  /// Number of notes the score expected over the practised range.
  final int expectedNotes;

  final int correctNotes;
  final int uncertainNotes;
  final int missedNotes;

  /// Extra/wrong notes, including notes that did not match the expected pitch.
  final int incorrectNotes;

  final int startedAtUs;
  final int endedAtUs;

  final double timingMeanAbsMs;
  final double timingStdDevMs;

  final List<MeasureSummary> measureSummaries;

  int get resolvedNotes => correctNotes + uncertainNotes + missedNotes;

  int get totalNoteEvents => correctNotes + uncertainNotes + missedNotes + incorrectNotes;

  double get completion =>
      expectedNotes == 0 ? 1 : (resolvedNotes / expectedNotes).clamp(0.0, 1.0);

  /// Percentage of correct or near-correct notes, penalising wrong notes.
  double get accuracyPercent {
    final denominator = expectedNotes + incorrectNotes;
    if (denominator == 0) return 100;
    return ((correctNotes + uncertainNotes * 0.5) / denominator * 100)
        .clamp(0.0, 100.0);
  }

  /// Integer score used on the results screen.
  int get score => accuracyPercent.round();

  int get durationUs => (endedAtUs - startedAtUs).clamp(0, 1 << 62);

  double get durationSeconds => durationUs / 1000000;

  bool get hasTimingData => resolvedNotes > 0;

  PracticeSummary copyWith({
    String? scoreTitle,
    String? partId,
    int? expectedNotes,
    int? correctNotes,
    int? uncertainNotes,
    int? missedNotes,
    int? incorrectNotes,
    int? startedAtUs,
    int? endedAtUs,
    double? timingMeanAbsMs,
    double? timingStdDevMs,
    List<MeasureSummary>? measureSummaries,
  }) {
    return PracticeSummary(
      scoreTitle: scoreTitle ?? this.scoreTitle,
      partId: partId ?? this.partId,
      expectedNotes: expectedNotes ?? this.expectedNotes,
      correctNotes: correctNotes ?? this.correctNotes,
      uncertainNotes: uncertainNotes ?? this.uncertainNotes,
      missedNotes: missedNotes ?? this.missedNotes,
      incorrectNotes: incorrectNotes ?? this.incorrectNotes,
      startedAtUs: startedAtUs ?? this.startedAtUs,
      endedAtUs: endedAtUs ?? this.endedAtUs,
      timingMeanAbsMs: timingMeanAbsMs ?? this.timingMeanAbsMs,
      timingStdDevMs: timingStdDevMs ?? this.timingStdDevMs,
      measureSummaries: measureSummaries ?? this.measureSummaries,
    );
  }

  Map<String, Object?> toMap() => <String, Object?>{
    'scoreTitle': scoreTitle,
    'partId': partId,
    'expectedNotes': expectedNotes,
    'correctNotes': correctNotes,
    'uncertainNotes': uncertainNotes,
    'missedNotes': missedNotes,
    'incorrectNotes': incorrectNotes,
    'startedAtUs': startedAtUs,
    'endedAtUs': endedAtUs,
    'timingMeanAbsMs': timingMeanAbsMs,
    'timingStdDevMs': timingStdDevMs,
    'accuracyPercent': accuracyPercent,
    'measures': measureSummaries
        .map(
          (measure) => <String, Object?>{
            'measureNumber': measure.measureNumber,
            'expected': measure.expected,
            'correct': measure.correct,
            'incorrect': measure.incorrect,
            'missed': measure.missed,
          },
        )
        .toList(growable: false),
  };

  @override
  String toString() =>
      'PracticeSummary($scoreTitle, ${accuracyPercent.toStringAsFixed(1)}%, '
      '$correctNotes correct, $incorrectNotes wrong, $missedNotes missed)';
}
