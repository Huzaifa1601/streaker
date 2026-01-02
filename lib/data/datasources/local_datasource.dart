// lib/data/datasources/local_datasource.dart
import 'package:hive/hive.dart';
import '../models/streak_model.dart';
import '../models/badge_model.dart';
import '../models/user_model.dart';

class LocalDatasource {
  static const String streakBox = 'streaks_box';
  static const String userBox = 'user_box';
  static const String badgeBox = 'badge_box';
  static const String settingsBox = 'settings_box'; // ✅ NEW

  Future<void> init() async {
    // Hive init should be done in main
    if (!Hive.isAdapterRegistered(0)) {
      Hive.registerAdapter(StreakModelAdapter());
    }
    if (!Hive.isAdapterRegistered(1)) {
      Hive.registerAdapter(BadgeModelAdapter());
    }
    if (!Hive.isAdapterRegistered(2)) {
      Hive.registerAdapter(UserModelAdapter());
    }

    await Hive.openBox<StreakModel>(streakBox);
    await Hive.openBox<UserModel>(userBox);
    await Hive.openBox<BadgeModel>(badgeBox);
    await Hive.openBox(settingsBox); // ✅ NEW
  }

  Box<StreakModel> get streaks => Hive.box<StreakModel>(streakBox);
  Box<UserModel> get users => Hive.box<UserModel>(userBox);
  Box<BadgeModel> get badges => Hive.box<BadgeModel>(badgeBox);
  Box get settings => Hive.box(settingsBox); // ✅ NEW

  Future<List<StreakModel>> fetchAllStreaks() async {
    return streaks.values.toList();
  }

  Future<void> saveStreak(StreakModel model) async {
    await streaks.put(model.id, model);
  }

  Future<void> deleteStreak(String id) async {
    await streaks.delete(id);
  }

  Future<UserModel?> fetchUser() async {
    if (users.isEmpty) return null;
    return users.values.first;
  }

  Future<void> saveUser(UserModel model) async {
    await users.put(model.id, model);
  }

  Future<void> saveBadge(BadgeModel model) async {
    await badges.put(model.id, model);
  }

  Future<List<UserModel>> fetchAllUsers() async {
    return users.values.toList();
  }

  Future<List<BadgeModel>> getAllBadges() async => badges.values.toList();

  // --------------------------------------------------
  // ✅ ONBOARDING FLAG
  // --------------------------------------------------

  bool getHasOnboarded() {
    return settings.get('hasOnboarded', defaultValue: false);
  }

  Future<void> setHasOnboarded(bool value) async {
    await settings.put('hasOnboarded', value);
  }
}
