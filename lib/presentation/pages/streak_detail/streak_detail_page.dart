// lib/presentation/pages/streak_detail/streak_detail_page.dart
import 'package:flutter/material.dart';
import '../../../domain/entities/streak.dart';
import '../../../core/widgets/confetti_widget.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../viewmodels/providers.dart';
import '../../../core/theme/app_colors.dart';

class StreakDetailPage extends ConsumerStatefulWidget {
  static const routeName = '/detail';
  final Streak streak;
  const StreakDetailPage({Key? key, required this.streak}) : super(key: key);

  @override
  ConsumerState<StreakDetailPage> createState() => _StreakDetailPageState();
}

class _StreakDetailPageState extends ConsumerState<StreakDetailPage> {
  bool celebrating = false;

  Future<void> _toggle() async {
    await ref
        .read(streakViewModelProvider.notifier)
        .toggleComplete(widget.streak.id);
    setState(() => celebrating = true);
    Future.delayed(
      const Duration(seconds: 1),
      () => setState(() => celebrating = false),
    );
  }

  @override
  Widget build(BuildContext context) {
    final s = widget.streak;
    return Scaffold(
      appBar: AppBar(title: Text(s.title)),
      body: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Card(
                  color: AppColors.card,
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: [
                        Text(
                          s.title,
                          style: Theme.of(context).textTheme.headlineSmall
                              ?.copyWith(color: Colors.white),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          s.description,
                          style: Theme.of(context).textTheme.bodyMedium
                              ?.copyWith(color: Colors.white70),
                        ),
                        const SizedBox(height: 12),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Current: ${s.currentStreak}',
                              style: const TextStyle(color: Colors.white),
                            ),
                            Text(
                              'Best: ${s.bestStreak}',
                              style: const TextStyle(color: Colors.white70),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: _toggle,
                  child: const Text('Mark as Done Today'),
                ),
                const SizedBox(height: 16),
                Expanded(
                  child: ListView(
                    children: s.history.reversed
                        .map(
                          (d) => ListTile(
                            title: Text('${d.toLocal()}'.split(' ')[0]),
                          ),
                        )
                        .toList(),
                  ),
                ),
              ],
            ),
          ),
          if (celebrating)
            const Positioned.fill(child: ConfettiWidgetCommon(play: true)),
        ],
      ),
    );
  }
}
