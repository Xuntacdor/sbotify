import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:score_following/score_following.dart';
import 'package:sbotify/src/data/models/practice_session_detail.dart';
import 'package:sbotify/src/data/models/practice_session_record.dart';
import 'package:sbotify/src/data/providers.dart';
import 'package:sbotify/src/features/history/history_screen.dart';
import 'package:sbotify/src/features/history/practice_history_detail_screen.dart';

PracticeSessionRecord _session({
  String id = 'session-1',
  String title = 'Moonlight Sonata',
  double accuracy = 81,
  int correct = 34,
  int expected = 40,
  int missed = 4,
  int incorrect = 2,
  bool completed = true,
}) {
  final started = DateTime(2026, 5, 1, 10, 30);
  return PracticeSessionRecord(
    id: id,
    scoreId: 'score-1',
    scoreTitle: title,
    instrumentId: 'piano',
    instrumentName: 'Piano',
    startedAt: started,
    endedAt: started.add(const Duration(seconds: 90)),
    durationSeconds: 90,
    expectedNotes: expected,
    correctNotes: correct,
    uncertainNotes: 0,
    missedNotes: missed,
    incorrectNotes: incorrect,
    accuracyPercent: accuracy,
    timingMeanAbsMs: 24,
    timingStdDevMs: 6,
    completed: completed,
  );
}

PracticeEventRecord _event(
  String noteId,
  AlignmentStatus status,
  int measure,
  int step,
) {
  return PracticeEventRecord(
    expectedNoteId: noteId,
    expectedMidi: 60,
    detectedMidis: status == AlignmentStatus.correct ? const [60] : const [],
    status: status,
    confidence: 1,
    timingErrorMs: status == AlignmentStatus.correct ? 12 : 0,
    measureNumber: measure,
    stepIndex: step,
    timestampUs: step * 500000,
  );
}

PracticeSessionDetail _detail() {
  return PracticeSessionDetail(
    session: _session(),
    events: [
      _event('n1', AlignmentStatus.correct, 1, 0),
      _event('n2', AlignmentStatus.correct, 1, 1),
      _event('n3', AlignmentStatus.missed, 2, 2),
      _event('n4', AlignmentStatus.incorrect, 2, 3),
    ],
  );
}

Future<void> _pumpHistory(
  WidgetTester tester,
  List<PracticeSessionRecord> sessions,
) async {
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        historyProvider.overrideWith(
          (ref) => Stream<List<PracticeSessionRecord>>.value(sessions),
        ),
      ],
      child: const MaterialApp(home: HistoryScreen()),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('lists saved sessions with their scores', (tester) async {
    await _pumpHistory(tester, [
      _session(),
      _session(
        id: 'session-2',
        title: 'Nocturne',
        accuracy: 44,
        correct: 20,
        expected: 40,
        missed: 15,
        incorrect: 5,
      ),
    ]);

    expect(find.text('Moonlight Sonata'), findsOneWidget);
    expect(find.text('Nocturne'), findsOneWidget);
    expect(find.text('81'), findsOneWidget);
    expect(find.text('44'), findsOneWidget);
    expect(find.textContaining('34/40 correct'), findsOneWidget);
    expect(find.textContaining('2 takes'), findsOneWidget);
  });

  testWidgets('shows an empty state before any take is saved', (tester) async {
    await _pumpHistory(tester, const []);

    expect(find.text('Nothing practised yet'), findsOneWidget);
  });

  testWidgets('shows a saved session in the shared result layout', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        home: PracticeHistoryDetailView(detail: _detail(), onDelete: () {}),
      ),
    );

    expect(find.text('Session detail'), findsOneWidget);
    expect(find.text('81'), findsOneWidget);
    expect(find.text('Take complete'), findsOneWidget);
    expect(find.text('Moonlight Sonata'), findsOneWidget);
    expect(find.text('on Piano'), findsOneWidget);
    expect(find.byTooltip('Delete session'), findsOneWidget);

    await tester.scrollUntilVisible(find.text('M2'), 300);
    expect(find.text('M1'), findsOneWidget);
    expect(find.text('M2'), findsOneWidget);
  });

  testWidgets('hides the delete action when no callback is given', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(home: PracticeHistoryDetailView(detail: _detail())),
    );

    expect(find.byTooltip('Delete session'), findsNothing);
  });

  test('builds measure summaries from stored events', () {
    final summary = practiceSummaryFromDetail(_detail());

    expect(summary.scoreTitle, 'Moonlight Sonata');
    expect(summary.expectedNotes, 40);
    expect(summary.correctNotes, 34);
    expect(summary.missedNotes, 4);
    expect(summary.incorrectNotes, 2);
    expect(summary.measureSummaries, hasLength(2));

    final first = summary.measureSummaries.first;
    expect(first.measureNumber, 1);
    expect(first.correct, 2);
    expect(first.expected, 2);
    expect(first.incorrect, 0);
    expect(first.missed, 0);

    final second = summary.measureSummaries.last;
    expect(second.measureNumber, 2);
    expect(second.correct, 0);
    expect(second.missed, 1);
    expect(second.incorrect, 1);
  });
}
