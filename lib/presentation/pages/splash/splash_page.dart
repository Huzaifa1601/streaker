// lib/presentation/pages/splash/splash_page.dart
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/app_theme.dart';
import '../../viewmodels/providers.dart';
import '../scaffold/main_scaffold.dart';
import '../onboarding/onboarding_page.dart';

class SplashPage extends ConsumerStatefulWidget {
  static const routeName = '/';
  const SplashPage({Key? key}) : super(key: key);

  @override
  ConsumerState<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends ConsumerState<SplashPage> {
  @override
  void initState() {
    super.initState();
    _bootstrap();
  }

  Future<void> _bootstrap() async {
    final ds = ref.read(localDatasourceProvider);
    await ds.init();

    final bool hasOnboarded = ds.getHasOnboarded();

    Timer(const Duration(milliseconds: 800), () {
      if (!mounted) return;

      Navigator.of(context).pushReplacementNamed(
        hasOnboarded ? MainScaffold.routeName : OnboardingPage.routeName,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.dark().scaffoldBackgroundColor,
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.emoji_events,
              size: 72,
              color: Colors.white,
            ),
            const SizedBox(height: 16),
            Text(
              'Streakify',
              style: Theme.of(context)
                  .textTheme
                  .headlineMedium
                  ?.copyWith(color: Colors.white),
            ),
            const SizedBox(height: 8),
            Text(
              'Keep your habits alive — daily rewards and XP',
              style: Theme.of(context)
                  .textTheme
                  .bodyMedium
                  ?.copyWith(color: Colors.white70),
            ),
          ],
        ),
      ),
    );
  }
}
