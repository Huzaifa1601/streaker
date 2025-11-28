// lib/presentation/pages/calendar/calendar_page.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../viewmodels/providers.dart';
import '../../../core/theme/app_colors.dart';

class CalendarPage extends ConsumerWidget {
  static const routeName = '/calendar';
  const CalendarPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final streaks = ref.watch(streakViewModelProvider).streaks;
    // Very basic calendar history: merge all history dates
    final allDates = <DateTime>{};
    for (final s in streaks) {
      for (final d in s.history) {
        allDates.add(DateTime(d.year, d.month, d.day));
      }
    }
    final days = List.generate(
      30,
      (i) => DateTime.now().subtract(Duration(days: i)),
    );
    return Scaffold(
      appBar: AppBar(title: const Text('History Calendar')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 7,
            childAspectRatio: 1,
          ),
          itemCount: days.length,
          itemBuilder: (context, idx) {
            final d = days[idx];
            final done = allDates.any(
              (x) => x.year == d.year && x.month == d.month && x.day == d.day,
            );
            return Card(
              color: done
                  ? AppColors.neonGreen.withOpacity(0.2)
                  : Colors.white10,
              child: Center(
                child: Text(
                  '${d.day}',
                  style: TextStyle(
                    color: done ? AppColors.neonGreen : Colors.white70,
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
