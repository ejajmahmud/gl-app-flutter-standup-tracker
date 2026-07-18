import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../models/standup.dart';
import '../providers/standup_provider.dart';
import '../widgets/standup_card.dart';

/// Screen that displays all submitted daily standup entries.
class StandupListScreen extends ConsumerWidget {
  const StandupListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final List<Standup> standups = ref.watch(standupListProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Daily Standups'),
      ),
      body: standups.isEmpty
          ? const _EmptyStandupsView()
          : ListView.builder(
              itemCount: standups.length,
              itemBuilder: (BuildContext context, int index) {
                return StandupCard(standup: standups[index]);
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          context.push('/add');
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}

class _EmptyStandupsView extends StatelessWidget {
  const _EmptyStandupsView();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          Icon(
            Icons.assignment_outlined,
            size: 64,
          ),
          SizedBox(height: 16),
          Text('No standups yet. Add your first one!'),
        ],
      ),
    );
  }
}
