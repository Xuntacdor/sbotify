import 'package:flutter/material.dart';

import '../../widgets/empty_state.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('History')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
        children: [
          Text(
            'Practice sessions',
            style: Theme.of(
              context,
            ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 10),
          const EmptyState(
            icon: Icons.timeline,
            title: 'Nothing practised yet',
            message:
                'Finish a practice take and your accuracy, timing and '
                'measure-by-measure results will appear here.',
          ),
        ],
      ),
    );
  }
}
