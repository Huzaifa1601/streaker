// lib/presentation/pages/onboarding/onboarding_page.dart
import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';

class OnboardingPage extends StatefulWidget {
  static const routeName = '/onboarding';
  const OnboardingPage({Key? key}) : super(key: key);

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  final PageController _pc = PageController();
  int _idx = 0;

  final pages = [
    {
      'title': 'Create a Streak',
      'subtitle': 'Add daily habits like Gym, Reading, Saving.',
      'icon': Icons.add_task,
    },
    {
      'title': 'Grow your Streaks',
      'subtitle': 'Mark tasks daily and watch your streak grow.',
      'icon': Icons.auto_graph,
    },
    {
      'title': 'Earn Rewards',
      'subtitle': 'Collect badges, earn XP, level up.',
      'icon': Icons.emoji_events,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: PageView.builder(
                controller: _pc,
                itemCount: pages.length,
                onPageChanged: (i) => setState(() => _idx = i),
                itemBuilder: (context, i) {
                  final p = pages[i];
                  return Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          p['icon'] as IconData,
                          size: 120,
                          color: AppColors.neonBlue,
                        ),
                        const SizedBox(height: 24),
                        Text(
                          p['title'] as String,
                          style: Theme.of(context).textTheme.headlineSmall
                              ?.copyWith(color: Colors.white),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          p['subtitle'] as String,
                          style: Theme.of(context).textTheme.bodyMedium
                              ?.copyWith(color: Colors.white70),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                pages.length,
                (i) => AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  margin: const EdgeInsets.all(6),
                  width: _idx == i ? 22 : 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: _idx == i ? AppColors.neonPink : Colors.white24,
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.neonGreen,
                  minimumSize: const Size.fromHeight(48),
                ),
                onPressed: () {
                  if (_idx < pages.length - 1) {
                    _pc.nextPage(
                      duration: const Duration(milliseconds: 400),
                      curve: Curves.ease,
                    );
                  } else {
                    Navigator.of(context).pushReplacementNamed('/home');
                  }
                },
                child: Text(_idx < pages.length - 1 ? 'Next' : 'Get Started'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
