import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/providers.dart';
import '../../widgets/empty_state.dart';
import 'score_view.dart';

class ScorePreviewScreen extends ConsumerWidget {
  const ScorePreviewScreen({
    super.key,
    required this.scoreId,
    required this.title,
  });

  final String scoreId;
  final String title;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final score = ref.watch(storedScoreProvider(scoreId));
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: score.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) => EmptyState(
          icon: Icons.error_outline,
          title: 'Could not load this score',
          message: '$error',
          action: FilledButton.tonalIcon(
            onPressed: () => ref.invalidate(storedScoreProvider(scoreId)),
            icon: const Icon(Icons.refresh),
            label: const Text('Try again'),
          ),
        ),
        data: (loaded) {
          if (loaded == null) {
            return const EmptyState(
              icon: Icons.search_off,
              title: 'Score not found',
              message: 'It may have been removed from the library.',
            );
          }
          return Padding(
            padding: const EdgeInsets.fromLTRB(0, 8, 0, 16),
            child: ScoreView(score: loaded),
          );
        },
      ),
    );
  }
}
