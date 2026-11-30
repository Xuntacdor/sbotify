import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../state/instrument_provider.dart';
import '../../widgets/empty_state.dart';
import '../instrument/instrument_picker.dart';

class LibraryScreen extends ConsumerWidget {
  const LibraryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final instrument = ref.watch(instrumentProvider);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Library'),
        actions: [
          IconButton(
            tooltip: 'Import score',
            onPressed: () => _notYet(context),
            icon: const Icon(Icons.add),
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
          EmptyState(
            icon: Icons.library_music_outlined,
            title: 'No scores yet',
            message:
                'Import a MusicXML, compressed .mxl or MIDI file to start '
                'practising. Everything stays on this device.',
            action: FilledButton.tonalIcon(
              onPressed: () => _notYet(context),
              icon: const Icon(Icons.upload_file),
              label: const Text('Import a score'),
            ),
          ),
        ],
      ),
    );
  }

  void _notYet(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Score import is coming right up.')),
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
