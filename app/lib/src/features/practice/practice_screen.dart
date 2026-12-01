import 'dart:async';

import 'package:audio_capture/audio_capture.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:music_score/music_score.dart';
import 'package:pitch_detection/pitch_detection.dart';
import 'package:uuid/uuid.dart';

import '../../data/providers.dart';
import '../../state/instrument_provider.dart';
import '../../widgets/empty_state.dart';
import '../results/practice_result_screen.dart';
import '../score_view/score_view.dart';
import 'practice_session_engine.dart';
import 'practice_session_state.dart';
import 'score_demo_audio_capture.dart';

/// Live practice take for one stored score.
///
/// The screen loads the full score, then hands the audio pipeline to
/// [_PracticeRunner], which owns the capture -> detection -> following chain.
class PracticeScreen extends ConsumerWidget {
  const PracticeScreen({
    super.key,
    required this.scoreId,
    required this.title,
    this.demo = false,
  });

  final String scoreId;
  final String title;

  /// When true, the score is played back as synthesised tones instead of using
  /// the microphone. Useful for trying the follower on a simulator.
  final bool demo;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final score = ref.watch(storedScoreProvider(scoreId));
    final instrument = ref.watch(instrumentProvider);

    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: score.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) => Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: EmptyState(
              icon: Icons.error_outline,
              title: 'Could not load this score',
              message: '$error',
              action: FilledButton.tonalIcon(
                onPressed: () => ref.invalidate(storedScoreProvider(scoreId)),
                icon: const Icon(Icons.refresh),
                label: const Text('Try again'),
              ),
            ),
          ),
        ),
        data: (loaded) {
          if (loaded == null) {
            return const Center(
              child: Padding(
                padding: EdgeInsets.all(24),
                child: EmptyState(
                  icon: Icons.search_off,
                  title: 'Score not found',
                  message: 'It may have been removed from the library.',
                ),
              ),
            );
          }
          if (loaded.isEmpty) {
            return const Center(
              child: Padding(
                padding: EdgeInsets.all(24),
                child: EmptyState(
                  icon: Icons.music_off,
                  title: 'Nothing to practise',
                  message: 'This score has no playable notes.',
                ),
              ),
            );
          }
          return _PracticeRunner(
            scoreId: scoreId,
            score: loaded,
            instrument: instrument,
            demo: demo,
          );
        },
      ),
    );
  }
}

class _PracticeRunner extends ConsumerStatefulWidget {
  const _PracticeRunner({
    required this.scoreId,
    required this.score,
    required this.instrument,
    required this.demo,
  });

  final String scoreId;
  final MusicScore score;
  final InstrumentProfile instrument;
  final bool demo;

  @override
  ConsumerState<_PracticeRunner> createState() => _PracticeRunnerState();
}

class _PracticeRunnerState extends ConsumerState<_PracticeRunner> {
  late PracticeSessionEngine _engine;
  bool _navigated = false;
  bool _stopping = false;

  String? get _partId => widget.score.parts.firstOrNull?.id;

  @override
  void initState() {
    super.initState();
    _engine = _createEngine();
    _engine.addListener(_onEngineChanged);
    unawaited(_start());
  }

  PracticeSessionEngine _createEngine() {
    final partId = _partId;
    final AudioCapture capture = widget.demo
        ? ScoreDemoAudioCapture(score: widget.score, partId: partId)
        : RecordAudioCapture();
    return PracticeSessionEngine(
      score: widget.score,
      profile: widget.instrument,
      partId: partId,
      capture: capture,
    );
  }

  Future<void> _start() async {
    try {
      await _engine.start();
    } on Object {
      // The engine publishes the error through its state.
    }
  }

  void _onEngineChanged() {
    final state = _engine.value;
    if (state.isFinished && state.result != null) {
      unawaited(_showResult(state.result!));
    }
  }

  Future<void> _showResult(PracticeSessionResult result) async {
    if (_navigated || !mounted) return;
    _navigated = true;

    String? saveError;
    try {
      await ref
          .read(practiceRepositoryProvider)
          .saveSession(
            id: const Uuid().v4(),
            scoreId: widget.scoreId,
            instrumentId: widget.instrument.id,
            instrumentName: widget.instrument.name,
            summary: result.summary,
            alignments: result.alignments,
            completed: result.completed,
          );
    } on Object catch (error) {
      saveError = error.toString();
    }
    if (!mounted) return;
    await Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(
        builder: (context) => PracticeResultScreen(
          summary: result.summary,
          instrumentName: widget.instrument.name,
          completed: result.completed,
          saveError: saveError,
        ),
      ),
    );
  }

  Future<void> _confirmStop() async {
    if (_stopping) return;
    final state = _engine.value;
    if (state.hasError) {
      if (mounted) Navigator.of(context).pop();
      return;
    }
    if (state.isFinished) {
      if (state.result != null) unawaited(_showResult(state.result!));
      return;
    }

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Stop practising?'),
        content: const Text(
          'The notes you played so far will be saved and you will see a '
          'summary.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Keep playing'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Stop'),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;

    setState(() => _stopping = true);
    await _engine.stop();
    if (mounted) setState(() => _stopping = false);
  }

  Future<void> _retry() async {
    final previous = _engine;
    previous.removeListener(_onEngineChanged);
    unawaited(previous.close());
    setState(() {
      _navigated = false;
      _stopping = false;
      _engine = _createEngine();
      _engine.addListener(_onEngineChanged);
    });
    unawaited(_start());
  }

  @override
  void dispose() {
    _engine.removeListener(_onEngineChanged);
    unawaited(_engine.close());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) return;
        unawaited(_confirmStop());
      },
      child: ValueListenableBuilder<PracticeSessionState>(
        valueListenable: _engine,
        builder: (context, state, _) {
          if (state.hasError) {
            return _ErrorBody(
              message: state.errorMessage ?? 'Audio capture failed.',
              demo: widget.demo,
              onRetry: _retry,
              onBack: () => Navigator.of(context).pop(),
            );
          }
          if (state.isPreparing) {
            return _PreparingBody(demo: widget.demo);
          }
          return _SessionBody(
            score: widget.score,
            partId: _partId,
            state: state,
            stopping: _stopping,
            onStop: _confirmStop,
          );
        },
      ),
    );
  }
}

class _PreparingBody extends StatelessWidget {
  const _PreparingBody({required this.demo});

  final bool demo;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const CircularProgressIndicator(),
          const SizedBox(height: 18),
          Text(
            demo ? 'Preparing the demo take…' : 'Starting the microphone…',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 6),
          Text(
            demo
                ? 'The score will play as tones so you can watch the follower.'
                : 'Allow microphone access to follow your playing.',
            textAlign: TextAlign.center,
            style: Theme.of(
              context,
            ).textTheme.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
          ),
        ],
      ),
    );
  }
}

class _ErrorBody extends StatelessWidget {
  const _ErrorBody({
    required this.message,
    required this.demo,
    required this.onRetry,
    required this.onBack,
  });

  final String message;
  final bool demo;
  final VoidCallback onRetry;
  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: EmptyState(
          icon: Icons.mic_off_outlined,
          title: demo ? 'The demo could not start' : 'Microphone unavailable',
          message: message,
          action: Column(
            children: [
              FilledButton.tonalIcon(
                onPressed: onRetry,
                icon: const Icon(Icons.refresh),
                label: const Text('Try again'),
              ),
              const SizedBox(height: 8),
              TextButton(onPressed: onBack, child: const Text('Back')),
            ],
          ),
        ),
      ),
    );
  }
}

class _SessionBody extends StatelessWidget {
  const _SessionBody({
    required this.score,
    required this.partId,
    required this.state,
    required this.stopping,
    required this.onStop,
  });

  final MusicScore score;
  final String? partId;
  final PracticeSessionState state;
  final bool stopping;
  final VoidCallback onStop;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _StatusHeader(state: state),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 6),
            child: ScoreView(
              score: score,
              partId: partId,
              highlights: state.highlights,
              followNoteId: state.currentNoteId,
            ),
          ),
        ),
        _SessionFooter(state: state, stopping: stopping, onStop: onStop),
      ],
    );
  }
}

class _StatusHeader extends StatelessWidget {
  const _StatusHeader({required this.state});

  final PracticeSessionState state;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 6),
      child: Card(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  _Metric(
                    label: 'Measure',
                    value: state.currentMeasure == 0
                        ? '—'
                        : '${state.currentMeasure}',
                  ),
                  _Metric(
                    label: 'Tempo',
                    value: '${state.tempoBpm.round()} BPM',
                  ),
                  _Metric(label: 'Elapsed', value: state.elapsedLabel),
                  _Metric(
                    label: 'Progress',
                    value: '${(state.progress * 100).round()}%',
                  ),
                ],
              ),
              const SizedBox(height: 10),
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: LinearProgressIndicator(
                  value: state.progress,
                  minHeight: 7,
                  backgroundColor: scheme.surfaceContainerHighest,
                ),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Icon(Icons.mic, size: 16, color: scheme.primary),
                  const SizedBox(width: 8),
                  Expanded(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(6),
                      child: LinearProgressIndicator(
                        value: state.level,
                        minHeight: 6,
                        color: scheme.tertiary,
                        backgroundColor: scheme.surfaceContainerHighest,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    state.level < 0.05 ? 'quiet' : 'listening',
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Metric extends StatelessWidget {
  const _Metric({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: Theme.of(
              context,
            ).textTheme.labelSmall?.copyWith(color: scheme.onSurfaceVariant),
          ),
          Text(
            value,
            style: Theme.of(
              context,
            ).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
          ),
        ],
      ),
    );
  }
}

class _SessionFooter extends StatelessWidget {
  const _SessionFooter({
    required this.state,
    required this.stopping,
    required this.onStop,
  });

  final PracticeSessionState state;
  final bool stopping;
  final VoidCallback onStop;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: _NoteLine(
                  label: 'Play',
                  names: state.expectedNoteNames,
                  color: scheme.primary,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _NoteLine(
                  label: 'Heard',
                  names: state.activeNoteNames,
                  color: scheme.tertiary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              onPressed: stopping ? null : onStop,
              icon: stopping
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.stop),
              label: Text(stopping ? 'Saving…' : 'Stop practice'),
            ),
          ),
        ],
      ),
    );
  }
}

class _NoteLine extends StatelessWidget {
  const _NoteLine({
    required this.label,
    required this.names,
    required this.color,
  });

  final String label;
  final List<String> names;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: Theme.of(
            context,
          ).textTheme.labelSmall?.copyWith(color: scheme.onSurfaceVariant),
        ),
        const SizedBox(height: 4),
        if (names.isEmpty)
          Text(
            '—',
            style: Theme.of(
              context,
            ).textTheme.titleMedium?.copyWith(color: scheme.onSurfaceVariant),
          )
        else
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [
              for (final name in names)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    name,
                    style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      color: color,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
            ],
          ),
      ],
    );
  }
}
