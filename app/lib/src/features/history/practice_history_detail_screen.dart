import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:practice_evaluator/practice_evaluator.dart';
import 'package:score_following/score_following.dart';

import '../../data/models/practice_session_detail.dart';
import '../../data/providers.dart';
import '../../widgets/empty_state.dart';
import '../results/practice_result_screen.dart';

/// Loads one saved session and shows it with the shared result layout.
class PracticeHistoryDetailScreen extends ConsumerWidget {
  const PracticeHistoryDetailScreen({super.key, required this.sessionId});

  final String sessionId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final detail = ref.watch(practiceDetailProvider(sessionId));
    return detail.when(
      loading: () =>
          const Scaffold(body: Center(child: CircularProgressIndicator())),
      error: (error, _) => Scaffold(
        appBar: AppBar(title: const Text('Session detail')),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: EmptyState(
              icon: Icons.error_outline,
              title: 'Could not load this session',
              message: '$error',
              action: FilledButton.tonalIcon(
                onPressed: () =>
                    ref.invalidate(practiceDetailProvider(sessionId)),
                icon: const Icon(Icons.refresh),
                label: const Text('Try again'),
              ),
            ),
          ),
        ),
      ),
      data: (loaded) {
        if (loaded == null) {
          return Scaffold(
            appBar: AppBar(title: const Text('Session detail')),
            body: const Center(
              child: Padding(
                padding: EdgeInsets.all(24),
                child: EmptyState(
                  icon: Icons.search_off,
                  title: 'Session not found',
                  message: 'It may have been deleted.',
                ),
              ),
            ),
          );
        }
        return PracticeHistoryDetailView(
          detail: loaded,
          onDelete: () => _confirmDelete(context, ref),
        );
      },
    );
  }

  Future<void> _confirmDelete(BuildContext context, WidgetRef ref) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete this session?'),
        content: const Text(
          'The result and its note-by-note events will be removed from this '
          'device.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    try {
      await ref.read(practiceRepositoryProvider).deleteSession(sessionId);
      if (context.mounted) Navigator.of(context).pop();
    } on Object catch (error) {
      if (context.mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Could not delete: $error')));
      }
    }
  }
}

/// Stateless rendering of a saved session, shared with widget tests.
class PracticeHistoryDetailView extends StatelessWidget {
  const PracticeHistoryDetailView({
    super.key,
    required this.detail,
    this.onDelete,
  });

  final PracticeSessionDetail detail;
  final VoidCallback? onDelete;

  @override
  Widget build(BuildContext context) {
    return PracticeResultScreen(
      title: 'Session detail',
      summary: practiceSummaryFromDetail(detail),
      instrumentName: detail.session.instrumentName,
      completed: detail.session.completed,
      actions: [
        if (onDelete != null)
          IconButton(
            tooltip: 'Delete session',
            onPressed: onDelete,
            icon: const Icon(Icons.delete_outline),
          ),
      ],
    );
  }
}

/// Rebuilds the display summary of a saved session from its stored events.
///
/// The session row keeps the aggregate counters; the events add the
/// measure-by-measure breakdown that the result screen shows.
PracticeSummary practiceSummaryFromDetail(PracticeSessionDetail detail) {
  final session = detail.session;
  final byMeasure = <int, List<PracticeEventRecord>>{};
  for (final event in detail.events) {
    byMeasure.putIfAbsent(event.measureNumber, () => []).add(event);
  }

  final measures = <MeasureSummary>[];
  for (final number in byMeasure.keys.toList()..sort()) {
    var correct = 0;
    var missed = 0;
    var incorrect = 0;
    for (final event in byMeasure[number]!) {
      switch (event.status) {
        case AlignmentStatus.correct:
        case AlignmentStatus.uncertain:
          correct++;
        case AlignmentStatus.missed:
          missed++;
        case AlignmentStatus.incorrect:
          incorrect++;
        case AlignmentStatus.pending:
          break;
      }
    }
    measures.add(
      MeasureSummary(
        measureNumber: number,
        expected: correct + missed,
        correct: correct,
        incorrect: incorrect,
        missed: missed,
      ),
    );
  }

  return PracticeSummary(
    scoreTitle: session.scoreTitle,
    expectedNotes: session.expectedNotes,
    correctNotes: session.correctNotes,
    uncertainNotes: session.uncertainNotes,
    missedNotes: session.missedNotes,
    incorrectNotes: session.incorrectNotes,
    startedAtUs: session.startedAt.millisecondsSinceEpoch * 1000,
    endedAtUs: session.endedAt.millisecondsSinceEpoch * 1000,
    timingMeanAbsMs: session.timingMeanAbsMs,
    timingStdDevMs: session.timingStdDevMs,
    measureSummaries: List<MeasureSummary>.unmodifiable(measures),
  );
}
