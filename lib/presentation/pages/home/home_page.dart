import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../viewmodels/providers.dart';
import '../../../core/widgets/animated_xp_bar.dart';
import '../../../core/widgets/confetti_widget.dart';
import '../../../core/theme/app_colors.dart';

import '../create_streak/create_streak_page.dart';
import '../streak_detail/streak_detail_page.dart';
import '../profile/profile_page.dart';

class HomePage extends ConsumerStatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  ConsumerState<HomePage> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage> {
  bool celebrate = false;

  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      ref.read(streakViewModelProvider.notifier).load();
      ref.read(userViewModelProvider.notifier).load();
    });
  }

  void _onComplete(String id) async {
    await ref.read(streakViewModelProvider.notifier).toggleComplete(id);

    setState(() => celebrate = true);

    Future.delayed(
      const Duration(seconds: 1),
      () => setState(() => celebrate = false),
    );
  }

  @override
  Widget build(BuildContext context) {
    final streakState = ref.watch(streakViewModelProvider);
    final userState = ref.watch(userViewModelProvider);

    final streaks = streakState.streaks;
    final user = userState.user;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Streakers'),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              Navigator.of(context).pushNamed('/settings');
            },
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.of(context).pushNamed(CreateStreakPage.routeName);
        },
        child: const Icon(Icons.add),
      ),
      body: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                if (user != null) ...[
                  AnimatedXpBar(
                    xp: user.xp,
                    level: user.level,
                    xpForNext: 100,
                  ),
                  const SizedBox(height: 16),
                ],
                Expanded(
                  child: streakState.loading
                      ? const Center(
                          child: CircularProgressIndicator(),
                        )
                      : streaks.isEmpty
                          ? _EmptyState(
                              onCreate: () {
                                Navigator.of(context).pushNamed(
                                  CreateStreakPage.routeName,
                                );
                              },
                            )
                          : ListView.builder(
                              itemCount: streaks.length,
                              itemBuilder: (context, index) {
                                final s = streaks[index];

                                return Card(
                                  color: AppColors.card,
                                  margin: const EdgeInsets.symmetric(
                                    vertical: 8,
                                  ),
                                  child: ListTile(
                                    title: Text(
                                      s.title,
                                      style: const TextStyle(
                                        color: Colors.white,
                                      ),
                                    ),
                                    subtitle: Text(
                                      '${s.currentStreak} day streak • Best ${s.bestStreak}',
                                      style: const TextStyle(
                                        color: Colors.white70,
                                      ),
                                    ),
                                    onTap: () {
                                      Navigator.of(context).push(
                                        MaterialPageRoute(
                                          builder: (_) =>
                                              StreakDetailPage(streak: s),
                                        ),
                                      );
                                    },
                                    trailing: ElevatedButton(
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: AppColors.neonBlue,
                                      ),
                                      onPressed: () => _onComplete(s.id),
                                      child: const Text('Done'),
                                    ),
                                  ),
                                );
                              },
                            ),
                ),
              ],
            ),
          ),
          if (celebrate)
            const Positioned.fill(
              child: ConfettiWidgetCommon(play: true),
            ),
        ],
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  final VoidCallback onCreate;

  const _EmptyState({required this.onCreate});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            Icons.emoji_objects,
            size: 64,
            color: Colors.white24,
          ),
          const SizedBox(height: 12),
          Text(
            'No streaks yet',
            style: Theme.of(context)
                .textTheme
                .titleMedium
                ?.copyWith(color: Colors.white70),
          ),
          const SizedBox(height: 8),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.neonGreen,
            ),
            onPressed: onCreate,
            child: const Text('Create your first streak'),
          ),
        ],
      ),
    );
  }
}
