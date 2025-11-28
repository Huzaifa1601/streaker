// lib/presentation/pages/splash/splash_page.dart
import 'dart:async';
import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';
import '../../viewmodels/providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/utils/notification_helper.dart';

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
    _initEverything();
  }

  Future<void> _initEverything() async {
    await NotificationHelper.init();
    // initialize datasource/hive from provider
    final ds = ref.read(localDatasourceProvider);
    await ds.init();
    // small splash delay
    Timer(const Duration(milliseconds: 800), () {
      Navigator.of(context).pushReplacementNamed('/onboarding');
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
            Icon(Icons.emoji_events, size: 72, color: Colors.white),
            const SizedBox(height: 16),
            Text(
              'Streakify',
              style: Theme.of(
                context,
              ).textTheme.headlineMedium?.copyWith(color: Colors.white),
            ),
            const SizedBox(height: 8),
            Text(
              'Keep your habits alive — daily rewards and XP',
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(color: Colors.white70),
            ),
          ],
        ),
      ),
    );
  }
}
