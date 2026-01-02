import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/app_colors.dart';
import '../../viewmodels/providers.dart';
import '../scaffold/main_scaffold.dart';

class OnboardingPage extends ConsumerStatefulWidget {
  static const routeName = '/onboarding';
  const OnboardingPage({Key? key}) : super(key: key);

  @override
  ConsumerState<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends ConsumerState<OnboardingPage> {
  final PageController _pc = PageController();
  int _idx = 0;

  final pages = [
    {
      'title': 'Create a Streak',
      'subtitle': 'Add daily habits like Gym, Reading, Saving.',
      'image': 'assets/images/onboarding1.png',
    },
    {
      'title': 'Grow your Streaks',
      'subtitle': 'Mark tasks daily and watch your streak grow.',
      'image': 'assets/images/onboarding2.png',
    },
    {
      'title': 'Earn Rewards',
      'subtitle': 'Collect badges, earn XP, level up.',
      'image': 'assets/images/onboarding3.png',
    },
  ];

  @override
  void dispose() {
    _pc.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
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
                        Image.asset(
                          p['image'] as String,
                          height: 240,
                          fit: BoxFit.contain,
                        ),
                        const SizedBox(height: 24),
                        Text(
                          p['title'] as String,
                          style: Theme.of(context)
                              .textTheme
                              .headlineSmall
                              ?.copyWith(color: Colors.orange),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          p['subtitle'] as String,
                          style: Theme.of(context)
                              .textTheme
                              .bodyLarge
                              ?.copyWith(color: Colors.orange),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),

            /// DOT INDICATOR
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
                    color: _idx == i ? Colors.yellow : Colors.grey,
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
            ),

            /// CTA BUTTON
            Padding(
              padding: const EdgeInsets.all(24),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  minimumSize: const Size.fromHeight(48),
                ),
                onPressed: () async {
                  if (_idx < pages.length - 1) {
                    _pc.nextPage(
                      duration: const Duration(milliseconds: 400),
                      curve: Curves.ease,
                    );
                  } else {
                    /// SAVE ONBOARDING COMPLETED
                    await ref
                        .read(localDatasourceProvider)
                        .setHasOnboarded(true);

                    /// GO TO MAIN APP SHELL
                    Navigator.of(context).pushReplacementNamed(
                      MainScaffold.routeName,
                    );
                  }
                },
                child: Text(
                  _idx < pages.length - 1 ? 'Next' : 'Get Started',
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
