import 'package:drift/drift.dart' show Value;
import 'package:practice_evaluator/practice_evaluator.dart';
import 'package:score_following/score_following.dart';

import '../database.dart';
import '../models/practice_session_detail.dart';
import '../models/practice_session_record.dart';

/// Persistence boundary for practice results and their note events.
class PracticeRepository {
  PracticeRepository(this._database);

  final AppDatabase _database;

  Stream<List<PracticeSessionRecord>> watchSessions() {
    return _database.watchPracticeSessions().map(
      (rows) =>
          rows.map(PracticeSessionRecord.fromRow).toList(growable: false),
    );
  }

  Future<List<PracticeSessionRecord>> allSessions() async {
    final rows = await _database.allPracticeSessions();
    return rows.map(PracticeSessionRecord.fromRow).toList(growable: false);
  }

  Future<PracticeSessionRecord?> findSession(String id) async {
    final row = await _database.practiceSessionById(id);
    return row == null ? null : PracticeSessionRecord.fromRow(row);
  }

  Future<PracticeSessionDetail?> loadDetail(String sessionId) async {
    final session = await findSession(sessionId);
    if (session == null) return null;
    final rows = await _database.eventsForSession(sessionId);
    return PracticeSessionDetail(
      session: session,
      events: rows
          .map(PracticeEventRecord.fromRow)
          .toList(growable: false),
    );
  }

  Future<void> saveSession({
    required String id,
    required String scoreId,
    required String instrumentId,
    required String instrumentName,
    required PracticeSummary summary,
    Iterable<AlignmentResult> alignments = const <AlignmentResult>[],
    bool completed = true,
    DateTime? startedAt,
    DateTime? endedAt,
  }) async {
    final started =
        startedAt ??
        DateTime.fromMicrosecondsSinceEpoch(summary.startedAtUs).toLocal();
    final ended =
        endedAt ??
        DateTime.fromMicrosecondsSinceEpoch(summary.endedAtUs).toLocal();

    final sessionRow = PracticeSessionsCompanion.insert(
      id: id,
      scoreId: scoreId,
      scoreTitle: summary.scoreTitle,
      instrumentId: instrumentId,
      instrumentName: instrumentName,
      startedAt: started,
      endedAt: ended,
      durationSeconds: Value((ended.difference(started)).inMilliseconds / 1000),
      expectedNotes: Value(summary.expectedNotes),
      correctNotes: Value(summary.correctNotes),
      uncertainNotes: Value(summary.uncertainNotes),
      missedNotes: Value(summary.missedNotes),
      incorrectNotes: Value(summary.incorrectNotes),
      accuracyPercent: Value(summary.accuracyPercent),
      timingMeanAbsMs: Value(summary.timingMeanAbsMs),
      timingStdDevMs: Value(summary.timingStdDevMs),
      completed: Value(completed),
    );

    final eventRows = <PracticeEventsCompanion>[];
    for (final alignment in alignments) {
      if (alignment.status == AlignmentStatus.pending) continue;
      eventRows.add(
        PracticeEventsCompanion.insert(
          sessionId: id,
          expectedNoteId: alignment.expectedNoteId,
          expectedMidi: Value(alignment.expectedMidi),
          detectedMidis: Value(
            alignment.detectedMidiNotes.join(','),
          ),
          status: alignment.status.name,
          confidence: Value(alignment.confidence),
          timingErrorMs: Value(alignment.timingErrorMs),
          measureNumber: Value(alignment.currentMeasure),
          stepIndex: Value(alignment.stepIndex),
          timestampUs: Value(alignment.timestampUs ?? 0),
        ),
      );
    }

    await _database.savePracticeSession(
      sessionRow,
      eventRows,
      scoreId: scoreId,
      practicedAt: ended,
    );
  }

  Future<void> deleteSession(String id) => _database.deletePracticeSession(id);
}
