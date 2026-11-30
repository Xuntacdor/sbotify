import '../database.dart';

/// Summary row of one saved practice session.
class PracticeSessionRecord {
  const PracticeSessionRecord({
    required this.id,
    required this.scoreId,
    required this.scoreTitle,
    required this.instrumentId,
    required this.instrumentName,
    required this.startedAt,
    required this.endedAt,
    required this.durationSeconds,
    required this.expectedNotes,
    required this.correctNotes,
    required this.uncertainNotes,
    required this.missedNotes,
    required this.incorrectNotes,
    required this.accuracyPercent,
    required this.timingMeanAbsMs,
    required this.timingStdDevMs,
    required this.completed,
  });

  factory PracticeSessionRecord.fromRow(PracticeSession row) {
    return PracticeSessionRecord(
      id: row.id,
      scoreId: row.scoreId,
      scoreTitle: row.scoreTitle,
      instrumentId: row.instrumentId,
      instrumentName: row.instrumentName,
      startedAt: row.startedAt,
      endedAt: row.endedAt,
      durationSeconds: row.durationSeconds,
      expectedNotes: row.expectedNotes,
      correctNotes: row.correctNotes,
      uncertainNotes: row.uncertainNotes,
      missedNotes: row.missedNotes,
      incorrectNotes: row.incorrectNotes,
      accuracyPercent: row.accuracyPercent,
      timingMeanAbsMs: row.timingMeanAbsMs,
      timingStdDevMs: row.timingStdDevMs,
      completed: row.completed,
    );
  }

  final String id;
  final String scoreId;
  final String scoreTitle;
  final String instrumentId;
  final String instrumentName;
  final DateTime startedAt;
  final DateTime endedAt;
  final double durationSeconds;
  final int expectedNotes;
  final int correctNotes;
  final int uncertainNotes;
  final int missedNotes;
  final int incorrectNotes;
  final double accuracyPercent;
  final double timingMeanAbsMs;
  final double timingStdDevMs;
  final bool completed;

  int get resolvedNotes => correctNotes + uncertainNotes + missedNotes;

  double get completion =>
      expectedNotes == 0 ? 1 : (resolvedNotes / expectedNotes).clamp(0.0, 1.0);

  int get score => accuracyPercent.round();

  @override
  String toString() =>
      'PracticeSessionRecord($id, $scoreTitle, $score%)';
}
