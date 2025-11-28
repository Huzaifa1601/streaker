// lib/presentation/pages/rewards/rewards_page.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../viewmodels/providers.dart';

class RewardsPage extends ConsumerWidget {
  static const routeName = '/rewards';
  const RewardsPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(userViewModelProvider).user;
    final xp = user?.xp ?? 0;
    final level = user?.level ?? 1;
    final badges = user?.badges ?? [];

    return Scaffold(
      appBar: AppBar(title: const Text('Rewards & Badges')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text(
              'Level $level • $xp XP',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 12),
            const Divider(),
            const SizedBox(height: 12),
            Text('Badges', style: Theme.of(context).textTheme.titleSmall),
            const SizedBox(height: 8),
            Expanded(
              child: badges.isEmpty
                  ? const Center(child: Text('No badges earned yet'))
                  : GridView.count(
                      crossAxisCount: 3,
                      children: badges
                          .map(
                            (b) => Card(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(Icons.emoji_events),
                                  const SizedBox(height: 6),
                                  Text(b.title),
                                ],
                              ),
                            ),
                          )
                          .toList(),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
