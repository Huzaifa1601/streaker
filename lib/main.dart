// lib/main.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'presentation/pages/splash/splash_page.dart';
import 'presentation/pages/onboarding/onboarding_page.dart';
import 'presentation/pages/home/home_page.dart';
import 'presentation/pages/create_streak/create_streak_page.dart';
import 'presentation/pages/streak_detail/streak_detail_page.dart';
import 'presentation/pages/calendar/calendar_page.dart';
import 'presentation/pages/rewards/rewards_page.dart';
import 'presentation/pages/profile/profile_page.dart';
import 'presentation/pages/settings/settings_page.dart';
import 'presentation/pages/themes/themes_page.dart';
import 'presentation/pages/notification/notification_settings_page.dart';
import 'core/theme/app_theme.dart';
import 'data/models/streak_model.dart';
import 'data/models/badge_model.dart';
import 'data/models/user_model.dart';
import 'core/utils/notification_helper.dart';
import 'presentation/viewmodels/providers.dart';
import 'package:path_provider/path_provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final dir = await getApplicationDocumentsDirectory();
  await Hive.initFlutter(dir.path);

  // register adapters
  Hive.registerAdapter(StreakModelAdapter());
  Hive.registerAdapter(BadgeModelAdapter());
  Hive.registerAdapter(UserModelAdapter());

  // init notifications
  await NotificationHelper.init();

  runApp(const ProviderScope(child: StreakApp()));
}

class StreakApp extends ConsumerWidget {
  const StreakApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // initialize datasource
    final ds = ref.read(localDatasourceProvider);
    ds.init();

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Streakers',
      theme: AppTheme.dark(),
      initialRoute: SplashPage.routeName,
      routes: {
        SplashPage.routeName: (ctx) => const SplashPage(),
        OnboardingPage.routeName: (ctx) => const OnboardingPage(),
        HomePage.routeName: (ctx) => const HomePage(),
        CreateStreakPage.routeName: (ctx) => const CreateStreakPage(),
        CalendarPage.routeName: (ctx) => const CalendarPage(),
        RewardsPage.routeName: (ctx) => const RewardsPage(),
        ProfilePage.routeName: (ctx) => const ProfilePage(),
        SettingsPage.routeName: (ctx) => const SettingsPage(),
        ThemesPage.routeName: (ctx) => const ThemesPage(),
        NotificationSettingsPage.routeName: (ctx) =>
            const NotificationSettingsPage(),
      },
      onGenerateRoute: (settings) {
        if (settings.name == StreakDetailPage.routeName &&
            settings.arguments is Map) {
          final map = settings.arguments as Map;
          return MaterialPageRoute(
            builder: (_) => StreakDetailPage(streak: map['streak']),
          );
        }
        return null;
      },
    );
  }
}
