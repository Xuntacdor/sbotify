import 'package:flutter/material.dart';
import 'package:practice_evaluator/practice_evaluator.dart';

/// Shows the outcome of one practice take.
///
/// The screen is intentionally data-driven: it only needs a [PracticeSummary]
/// so the same widget can show a fresh result or a saved session from history.
class PracticeResultScreen extends StatelessWidget {
  const PracticeResultScreen({
    super.key,
    required this.summary,
    this.instrumentName,
    this.completed = true,
    this.saveError,
    this.title = 'Practice result',
    this.actions = const <Widget>[],
  });

  final PracticeSummary summary;
  final String? instrumentName;
  final bool completed;

  /// Set when the session could not be written to the local database.
  final String? saveError;

  final String title;

  /// Extra app-bar actions, used by the history detail screen for deletion.
  final List<Widget> actions;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final score = summary.score;
    final accent = score >= 85
        ? const Color(0xFF2E7D32)
        : score >= 60
        ? const Color(0xFFEF6C00)
        : scheme.error;

    return Scaffold(
      appBar: AppBar(title: Text(title), actions: actions),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  _ScoreGauge(score: score, color: accent),
                  const SizedBox(height: 14),
                  Text(
                    completed ? 'Take complete' : 'Take stopped early',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    summary.scoreTitle,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                  if (instrumentName != null) ...[
                    const SizedBox(height: 2),
                    Text(
                      'on $instrumentName',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                  const SizedBox(height: 16),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: LinearProgressIndicator(
                      value: summary.completion,
                      minHeight: 8,
                      color: accent,
                      backgroundColor: scheme.surfaceContainerHighest,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    '${(summary.completion * 100).round()}% of the score '
                    'covered · ${_formatDuration(summary.durationSeconds)}',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              _StatCard(
                icon: Icons.check_circle_outline,
                label: 'Correct',
                value: '${summary.correctNotes}/${summary.expectedNotes}',
                color: const Color(0xFF2E7D32),
              ),
              _StatCard(
                icon: Icons.flag_outlined,
                label: 'Missed',
                value: '${summary.missedNotes}',
                color: const Color(0xFFEF6C00),
              ),
              _StatCard(
                icon: Icons.close_rounded,
                label: 'Wrong',
                value: '${summary.incorrectNotes}',
                color: scheme.error,
              ),
              _StatCard(
                icon: Icons.speed,
                label: 'Timing',
                value: summary.hasTimingData
                    ? '${summary.timingMeanAbsMs.round()} ms'
                    : '—',
                color: scheme.primary,
              ),
            ],
          ),
          if (summary.measureSummaries.isNotEmpty) ...[
            const SizedBox(height: 22),
            Text(
              'Measure by measure',
              style: Theme.of(
                context,
              ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 10),
            Card(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 6,
                ),
                child: Column(
                  children: [
                    for (final measure in summary.measureSummaries)
                      _MeasureRow(measure: measure),
                  ],
                ),
              ),
            ),
          ],
          if (saveError != null) ...[
            const SizedBox(height: 16),
            Card(
              color: scheme.errorContainer,
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Row(
                  children: [
                    Icon(Icons.warning_amber_rounded, color: scheme.error),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'This result could not be saved: $saveError',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: scheme.onErrorContainer,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
          const SizedBox(height: 24),
          FilledButton.icon(
            onPressed: () => Navigator.of(context).pop(),
            icon: const Icon(Icons.check),
            label: const Text('Done'),
          ),
        ],
      ),
    );
  }
}

String _formatDuration(double seconds) {
  final total = seconds.round();
  final minutes = total ~/ 60;
  final rest = total % 60;
  return '$minutes:${rest.toString().padLeft(2, '0')}';
}

class _ScoreGauge extends StatelessWidget {
  const _ScoreGauge({required this.score, required this.color});

  final int score;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      width: 132,
      height: 132,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: color.withValues(alpha: 0.12),
        border: Border.all(color: color, width: 4),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            '$score',
            style: Theme.of(context).textTheme.displaySmall?.copyWith(
              color: color,
              fontWeight: FontWeight.w800,
              height: 1,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            'accuracy',
            style: Theme.of(
              context,
            ).textTheme.labelMedium?.copyWith(color: scheme.onSurfaceVariant),
          ),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
  });

  final IconData icon;
  final String label;
  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      width: 158,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Icon(icon, size: 22, color: color),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  value,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(
                  label,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _MeasureRow extends StatelessWidget {
  const _MeasureRow({required this.measure});

  final MeasureSummary measure;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final accuracy = measure.accuracy;
    final color = accuracy >= 0.85
        ? const Color(0xFF2E7D32)
        : accuracy >= 0.6
        ? const Color(0xFFEF6C00)
        : scheme.error;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          SizedBox(
            width: 46,
            child: Text(
              'M${measure.measureNumber}',
              style: Theme.of(
                context,
              ).textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w700),
            ),
          ),
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(6),
              child: LinearProgressIndicator(
                value: accuracy,
                minHeight: 6,
                color: color,
                backgroundColor: scheme.surfaceContainerHigh,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Text(
            '${measure.correct}/${measure.expected}',
            style: Theme.of(context).textTheme.labelMedium,
          ),
          if (measure.incorrect > 0 || measure.missed > 0) ...[
            const SizedBox(width: 6),
            Text(
              '· ${measure.incorrect} wrong · ${measure.missed} missed',
              style: Theme.of(
                context,
              ).textTheme.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
            ),
          ],
        ],
      ),
    );
  }
}
