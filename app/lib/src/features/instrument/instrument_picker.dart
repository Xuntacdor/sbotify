import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pitch_detection/pitch_detection.dart';

import '../../state/instrument_provider.dart';

Future<void> showInstrumentPicker(BuildContext context, WidgetRef ref) async {
  final selected = ref.read(instrumentProvider);
  final chosen = await showModalBottomSheet<InstrumentProfile>(
    context: context,
    showDragHandle: true,
    isScrollControlled: true,
    builder: (context) {
      return SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 4, 20, 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Choose your instrument',
                style: Theme.of(
                  context,
                ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 4),
              Text(
                'Detection is tuned for one instrument per practice session.',
                style: Theme.of(context).textTheme.bodySmall,
              ),
              const SizedBox(height: 12),
              for (final profile in InstrumentProfiles.all)
                _InstrumentTile(
                  profile: profile,
                  selected: profile.id == selected.id,
                  onTap: () => Navigator.of(context).pop(profile),
                ),
              const SizedBox(height: 8),
            ],
          ),
        ),
      );
    },
  );
  if (chosen != null) {
    ref.read(instrumentProvider.notifier).setProfile(chosen);
  }
}

class _InstrumentTile extends StatelessWidget {
  const _InstrumentTile({
    required this.profile,
    required this.selected,
    required this.onTap,
  });

  final InstrumentProfile profile;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Material(
        color: selected ? scheme.primaryContainer : scheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(16),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            child: Row(
              children: [
                Icon(_iconFor(profile), color: scheme.primary),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        profile.name,
                        style: Theme.of(context).textTheme.titleSmall,
                      ),
                      Text(
                        profile.isPolyphonic
                            ? 'Polyphonic · up to ${profile.expectedPolyphony} notes'
                            : 'Single-line melody',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
                if (selected) Icon(Icons.check_circle, color: scheme.primary),
              ],
            ),
          ),
        ),
      ),
    );
  }

  IconData _iconFor(InstrumentProfile profile) {
    if (profile.id.contains('guitar')) return Icons.music_note;
    if (profile.id == 'piano') return Icons.piano;
    if (profile.id == 'violin') return Icons.music_note_outlined;
    if (profile.id == 'flute') return Icons.air;
    return Icons.music_note;
  }
}
