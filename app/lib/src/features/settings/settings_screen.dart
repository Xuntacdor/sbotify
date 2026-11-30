import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../state/instrument_provider.dart';
import '../instrument/instrument_picker.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final instrument = ref.watch(instrumentProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
        children: [
          Text(
            'Instrument',
            style: Theme.of(
              context,
            ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 10),
          Card(
            child: ListTile(
              leading: const Icon(Icons.piano),
              title: Text(instrument.name),
              subtitle: Text(
                instrument.isPolyphonic
                    ? 'Polyphonic · ${instrument.expectedPolyphony} voices'
                    : 'Monophonic',
              ),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => showInstrumentPicker(context, ref),
            ),
          ),
          const SizedBox(height: 24),
          Text(
            'About',
            style: Theme.of(
              context,
            ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 10),
          const Card(
            child: Column(
              children: [
                ListTile(
                  leading: Icon(Icons.offline_bolt_outlined),
                  title: Text('Works offline'),
                  subtitle: Text(
                    'Scores, practice history and audio analysis stay on this '
                    'device. No account, no upload.',
                  ),
                ),
                Divider(height: 1),
                ListTile(
                  leading: Icon(Icons.mic_none),
                  title: Text('Microphone'),
                  subtitle: Text(
                    'Audio is analysed in memory and discarded; only practice '
                    'results are saved.',
                  ),
                ),
                Divider(height: 1),
                ListTile(
                  leading: Icon(Icons.info_outline),
                  title: Text('Sbotify MVP'),
                  subtitle: Text('Real-time sheet follower · version 1.0.0'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
