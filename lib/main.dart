import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:path_provider/path_provider.dart';

import 'core/theme/app_theme.dart';
import 'core/utils/notification_helper.dart';

import 'data/models/streak_model.dart';
import 'data/models/badge_model.dart';
import 'data/models/user_model.dart';

import 'presentation/pages/splash/splash_page.dart';
import 'presentation/pages/onboarding/onboarding_page.dart';
import 'presentation/pages/create_streak/create_streak_page.dart';
import 'presentation/pages/streak_detail/streak_detail_page.dart';
import 'presentation/pages/calendar/calendar_page.dart';
import 'presentation/pages/rewards/rewards_page.dart';
import 'presentation/pages/profile/profile_page.dart';
import 'presentation/pages/settings/settings_page.dart';
import 'presentation/pages/themes/themes_page.dart';
import 'presentation/pages/notification/notification_settings_page.dart';
import 'presentation/pages/leaderboard/leaderboard_page.dart';
import 'presentation/pages/scaffold/main_scaffold.dart';

import 'presentation/viewmodels/providers.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final dir = await getApplicationDocumentsDirectory();
  await Hive.initFlutter(dir.path);

  Hive.registerAdapter(StreakModelAdapter());
  Hive.registerAdapter(BadgeModelAdapter());
  Hive.registerAdapter(UserModelAdapter());

  await NotificationHelper.init();

  runApp(
    const ProviderScope(
      child: StreakApp(),
    ),
  );
}

class StreakApp extends ConsumerWidget {
  const StreakApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Initialize local datasource ONCE
    ref.read(localDatasourceProvider).init();

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Streakers',
      theme: AppTheme.dark(),

      /// FIRST PAGE
      initialRoute: SplashPage.routeName,

      routes: {
        /// FLOW
        SplashPage.routeName: (_) => const SplashPage(),
        OnboardingPage.routeName: (_) => const OnboardingPage(),

        /// MAIN APP SHELL (BOTTOM NAV)
        MainScaffold.routeName: (_) => const MainScaffold(),

        /// PAGES PUSHED ON TOP
        CreateStreakPage.routeName: (_) => const CreateStreakPage(),
        CalendarPage.routeName: (_) => const CalendarPage(),
        RewardsPage.routeName: (_) => const RewardsPage(),
        ProfilePage.routeName: (_) => const ProfilePage(),
        SettingsPage.routeName: (_) => const SettingsPage(),
        ThemesPage.routeName: (_) => const ThemesPage(),
        NotificationSettingsPage.routeName: (_) =>
            const NotificationSettingsPage(),
        LeaderboardPage.routeName: (_) => const LeaderboardPage(),
      },

      onGenerateRoute: (settings) {
        if (settings.name == StreakDetailPage.routeName &&
            settings.arguments is Map) {
          final args = settings.arguments as Map;
          return MaterialPageRoute(
            builder: (_) => StreakDetailPage(
              streak: args['streak'],
            ),
          );
        }
        return null;
      },
    );
  }
}
