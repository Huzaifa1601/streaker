// lib/presentation/pages/home/home_page.dart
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
  static const routeName = '/home';
  const HomePage({Key? key}) : super(key: key);

  @override
  ConsumerState<HomePage> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage> {
  bool celebrate = false;

  @override
  void initState() {
    super.initState();
    ref.read(streakViewModelProvider.notifier).load();
    ref.read(userViewModelProvider.notifier).load();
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
        leading: IconButton(
          icon: const Icon(Icons.person),
          onPressed: () {
            Navigator.pushNamed(context, ProfilePage.routeName);
          },
        ),
        title: const Text('Streakers'),
        actions: [
          IconButton(
            onPressed: () => Navigator.of(context).pushNamed('/rewards'),
            icon: const Icon(Icons.emoji_events),
          ),
          IconButton(
            onPressed: () => Navigator.of(context).pushNamed('/settings'),
            icon: const Icon(Icons.settings),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () =>
            Navigator.of(context).pushNamed(CreateStreakPage.routeName),
        child: const Icon(Icons.add),
      ),
      body: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                if (user != null) ...[
                  AnimatedXpBar(xp: user.xp, level: user.level, xpForNext: 100),
                  const SizedBox(height: 16),
                ],
                Expanded(
                  child: streakState.loading
                      ? const Center(child: CircularProgressIndicator())
                      : streaks.isEmpty
                          ? Center(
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
                                    onPressed: () => Navigator.of(
                                      context,
                                    ).pushNamed(CreateStreakPage.routeName),
                                    child:
                                        const Text('Create your first streak'),
                                  ),
                                ],
                              ),
                            )
                          : ListView.builder(
                              itemCount: streaks.length,
                              itemBuilder: (context, i) {
                                final s = streaks[i];
                                return Card(
                                  color: AppColors.card,
                                  margin:
                                      const EdgeInsets.symmetric(vertical: 8),
                                  child: ListTile(
                                    onTap: () => Navigator.of(context).push(
                                      MaterialPageRoute(
                                        builder: (_) =>
                                            StreakDetailPage(streak: s),
                                      ),
                                    ),
                                    title: Text(
                                      s.title,
                                      style:
                                          const TextStyle(color: Colors.white),
                                    ),
                                    subtitle: Text(
                                      '${s.currentStreak} day streak • Best ${s.bestStreak}',
                                      style: const TextStyle(
                                          color: Colors.white70),
                                    ),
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
            const Positioned.fill(child: ConfettiWidgetCommon(play: true)),
        ],
      ),
    );
  }
}
