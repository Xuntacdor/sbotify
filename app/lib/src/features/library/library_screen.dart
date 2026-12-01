import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../data/models/stored_score.dart';
import '../../data/providers.dart';
import '../../state/instrument_provider.dart';
import '../../widgets/empty_state.dart';
import '../instrument/instrument_picker.dart';
import '../practice/practice_screen.dart';
import '../score_view/score_preview_screen.dart';
import 'library_providers.dart';
import 'score_import_service.dart';

class LibraryScreen extends ConsumerStatefulWidget {
  const LibraryScreen({super.key});

  @override
  ConsumerState<LibraryScreen> createState() => _LibraryScreenState();
}

class _LibraryScreenState extends ConsumerState<LibraryScreen> {
  bool _importing = false;

  Future<void> _importScore() async {
    if (_importing) return;
    setState(() => _importing = true);
    try {
      final file = await pickScoreFileFromDevice();
      if (file == null) return;
      final stored = await ref.read(scoreImportServiceProvider).import(file);
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Imported "${stored.title}".')));
    } on ScoreImportException catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(error.message)));
    } on Object catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Import failed: $error')));
    } finally {
      if (mounted) setState(() => _importing = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final instrument = ref.watch(instrumentProvider);
    final scores = ref.watch(libraryScoresProvider);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Library'),
        actions: [
          IconButton(
            tooltip: 'Import score',
            onPressed: _importing ? null : _importScore,
            icon: _importing
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.add),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
        children: [
          _InstrumentCard(
            name: instrument.name,
            polyphonic: instrument.isPolyphonic,
            onTap: () => showInstrumentPicker(context, ref),
          ),
          const SizedBox(height: 20),
          Text(
            'Your scores',
            style: Theme.of(
              context,
            ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 10),
          scores.when(
            loading: () => const Padding(
              padding: EdgeInsets.symmetric(vertical: 40),
              child: Center(child: CircularProgressIndicator()),
            ),
            error: (error, _) => EmptyState(
              icon: Icons.error_outline,
              title: 'Could not open the library',
              message: '$error',
              action: FilledButton.tonalIcon(
                onPressed: () => ref.invalidate(libraryScoresProvider),
                icon: const Icon(Icons.refresh),
                label: const Text('Try again'),
              ),
            ),
            data: (items) {
              if (items.isEmpty) {
                return EmptyState(
                  icon: Icons.library_music_outlined,
                  title: 'No scores yet',
                  message:
                      'Import a MusicXML, compressed .mxl or MIDI file to '
                      'start practising. Everything stays on this device.',
                  action: FilledButton.tonalIcon(
                    onPressed: _importing ? null : _importScore,
                    icon: const Icon(Icons.upload_file),
                    label: const Text('Import a score'),
                  ),
                );
              }
              return Column(
                children: [
                  for (final score in items)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: _ScoreCard(
                        score: score,
                        onTap: () => _showScoreDetails(context, score),
                      ),
                    ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }

  void _showScoreDetails(BuildContext context, StoredScore score) {
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (context) {
        final scheme = Theme.of(context).colorScheme;
        final navigator = Navigator.of(context);
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(24, 4, 24, 24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  score.title,
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                if (score.composer.isNotEmpty) ...[
                  const SizedBox(height: 2),
                  Text(
                    score.composer,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                ],
                const SizedBox(height: 18),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    _Fact(
                      icon: Icons.timer_outlined,
                      label: '${score.tempo.round()} BPM',
                    ),
                    _Fact(
                      icon: Icons.grid_4x4,
                      label: score.timeSignatureLabel,
                    ),
                    _Fact(
                      icon: Icons.straighten,
                      label: '${score.measureCount} measures',
                    ),
                    _Fact(
                      icon: Icons.people_outline,
                      label:
                          '${score.partCount} ${score.partCount == 1 ? 'part' : 'parts'}',
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                Text(
                  'Imported ${DateFormat.yMMMd().format(score.importedAt)}'
                  '${score.practiceCount == 0 ? '' : ' · practised ${score.practiceCount} ${score.practiceCount == 1 ? 'time' : 'times'}'}',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 18),
                FilledButton.icon(
                  onPressed: () {
                    navigator.pop();
                    navigator.push(
                      MaterialPageRoute<void>(
                        builder: (context) => PracticeScreen(
                          scoreId: score.id,
                          title: score.title,
                        ),
                      ),
                    );
                  },
                  icon: const Icon(Icons.play_arrow),
                  label: const Text('Practise'),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () {
                          navigator.pop();
                          navigator.push(
                            MaterialPageRoute<void>(
                              builder: (context) => ScorePreviewScreen(
                                scoreId: score.id,
                                title: score.title,
                              ),
                            ),
                          );
                        },
                        icon: const Icon(Icons.visibility_outlined),
                        label: const Text('Preview'),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () {
                          navigator.pop();
                          navigator.push(
                            MaterialPageRoute<void>(
                              builder: (context) => PracticeScreen(
                                scoreId: score.id,
                                title: score.title,
                                demo: true,
                              ),
                            ),
                          );
                        },
                        icon: const Icon(Icons.science_outlined),
                        label: const Text('Try demo'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _ScoreCard extends StatelessWidget {
  const _ScoreCard({required this.score, required this.onTap});

  final StoredScore score;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: scheme.primaryContainer,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(Icons.music_note, color: scheme.primary),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      score.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    if (score.composer.isNotEmpty)
                      Text(
                        score.composer,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                    const SizedBox(height: 4),
                    Text(
                      '${score.timeSignatureLabel} · '
                      '${score.tempo.round()} BPM · '
                      '${score.measureCount} measures',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
              if (score.practiceCount > 0)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: scheme.tertiaryContainer,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    '${score.practiceCount}×',
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: scheme.onTertiaryContainer,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              const SizedBox(width: 4),
              Icon(Icons.chevron_right, color: scheme.onSurfaceVariant),
            ],
          ),
        ),
      ),
    );
  }
}

class _Fact extends StatelessWidget {
  const _Fact({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: scheme.primary),
          const SizedBox(width: 6),
          Text(label, style: Theme.of(context).textTheme.labelMedium),
        ],
      ),
    );
  }
}

class _InstrumentCard extends StatelessWidget {
  const _InstrumentCard({
    required this.name,
    required this.polyphonic,
    required this.onTap,
  });

  final String name;
  final bool polyphonic;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Row(
            children: [
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  color: scheme.tertiaryContainer,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Icon(Icons.piano, color: scheme.tertiary),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Practising with',
                      style: Theme.of(context).textTheme.labelMedium?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                    Text(
                      name,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      polyphonic
                          ? 'Polyphonic detection'
                          : 'Monophonic detection',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
              TextButton(onPressed: onTap, child: const Text('Change')),
            ],
          ),
        ),
      ),
    );
  }
}
