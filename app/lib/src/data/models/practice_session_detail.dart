import 'package:score_following/score_following.dart';

import '../database.dart';
import 'practice_session_record.dart';

/// One persisted alignment between an expected score note and the performance.
class PracticeEventRecord {
  const PracticeEventRecord({
    required this.expectedNoteId,
    required this.status,
    required this.confidence,
    required this.timingErrorMs,
    required this.measureNumber,
    required this.stepIndex,
    required this.timestampUs,
    this.expectedMidi,
    this.detectedMidis = const <int>[],
  });

  factory PracticeEventRecord.fromRow(PracticeEvent row) {
    return PracticeEventRecord(
      expectedNoteId: row.expectedNoteId,
      expectedMidi: row.expectedMidi,
      detectedMidis: row.detectedMidis
          .split(',')
          .where((value) => value.isNotEmpty)
          .map(int.tryParse)
          .whereType<int>()
          .toList(growable: false),
      status: AlignmentStatus.values.firstWhere(
        (status) => status.name == row.status,
        orElse: () => AlignmentStatus.uncertain,
      ),
      confidence: row.confidence,
      timingErrorMs: row.timingErrorMs,
      measureNumber: row.measureNumber,
      stepIndex: row.stepIndex,
      timestampUs: row.timestampUs,
    );
  }

  factory PracticeEventRecord.fromAlignment(AlignmentResult result) {
    return PracticeEventRecord(
      expectedNoteId: result.expectedNoteId,
      expectedMidi: result.expectedMidi,
      detectedMidis: List<int>.unmodifiable(result.detectedMidiNotes),
      status: result.status,
      confidence: result.confidence,
      timingErrorMs: result.timingErrorMs,
      measureNumber: result.currentMeasure,
      stepIndex: result.stepIndex,
      timestampUs: result.timestampUs ?? 0,
    );
  }

  final String expectedNoteId;
  final int? expectedMidi;
  final List<int> detectedMidis;
  final AlignmentStatus status;
  final double confidence;
  final double timingErrorMs;
  final int measureNumber;
  final int stepIndex;
  final int timestampUs;

  bool get isSuccess =>
      status == AlignmentStatus.correct || status == AlignmentStatus.uncertain;

  bool get isError =>
      status == AlignmentStatus.incorrect ||
      status == AlignmentStatus.missed;

  @override
  String toString() =>
      'PracticeEventRecord($expectedNoteId, ${status.name})';
}

/// A practice session together with its per-note events.
class PracticeSessionDetail {
  const PracticeSessionDetail({
    required this.session,
    required this.events,
  });

  final PracticeSessionRecord session;
  final List<PracticeEventRecord> events;

  Iterable<PracticeEventRecord> get errors =>
      events.where((event) => event.isError);

  @override
  String toString() =>
      'PracticeSessionDetail(${session.id}, ${events.length} events)';
}
