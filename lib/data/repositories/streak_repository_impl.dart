import '../../domain/entities/streak.dart';
import '../../domain/entities/badge.dart';
import '../../domain/entities/user.dart';
import '../../domain/repositories/streak_repository.dart';
import '../datasources/local_datasource.dart';
import '../models/streak_model.dart';
import '../models/badge_model.dart';
import '../models/user_model.dart';

class StreakRepositoryImpl implements StreakRepository {
  final LocalDatasource datasource;
  StreakRepositoryImpl(this.datasource);

  // ------------------------------------------------
  // STREAKS
  // ------------------------------------------------

  @override
  Future<void> createStreak(Streak streak) async {
    final model = StreakModel.fromEntity(streak);
    await datasource.saveStreak(model);
  }

  /// ✅ REQUIRED BY INTERFACE
  @override
  Future<void> updateStreak(Streak streak) async {
    final model = StreakModel.fromEntity(streak);
    await datasource.saveStreak(model);
  }

  /// Alias for ViewModel
  @override
  Future<List<Streak>> fetchStreaks() async {
    return getAllStreaks();
  }

  @override
  Future<List<Streak>> getAllStreaks() async {
    final models = await datasource.fetchAllStreaks();
    return models.map((m) => m.toEntity()).toList();
  }

  @override
  Future<void> deleteStreak(String id) async {
    await datasource.deleteStreak(id);
  }

  @override
  Future<void> toggleComplete(String id, DateTime date) async {
    final box = datasource.streaks;
    final model = box.get(id);
    if (model == null) return;

    final day = DateTime(date.year, date.month, date.day);

    if (model.history.any(
      (d) => d.year == day.year && d.month == day.month && d.day == day.day,
    )) return;

    final last = model.lastChecked;
    final yesterday = day.subtract(const Duration(days: 1));

    int current = 1;
    int best = model.bestStreak;

    if (last != null) {
      final lastDay = DateTime(last.year, last.month, last.day);
      if (lastDay == yesterday) {
        current = model.currentStreak + 1;
      }
    }

    if (current > best) best = current;

    model
      ..currentStreak = current
      ..bestStreak = best
      ..lastChecked = date
      ..history = [...model.history, day]
      ..xp += 10;

    await model.save();

    final userModel = await datasource.fetchUser();
    if (userModel != null) {
      userModel.xp += 10;
      if (userModel.xp >= userModel.level * 100) {
        userModel.level += 1;
      }
      await userModel.save();
    }
  }

  // ------------------------------------------------
  // USER
  // ------------------------------------------------

  /// Alias for ViewModel
  @override
  Future<User> fetchUser() async {
    return getUser();
  }

  @override
  Future<User> getUser() async {
    final model = await datasource.fetchUser();
    if (model != null) return model.toEntity();

    final user = User(id: 'user_1', name: 'You');
    await datasource.saveUser(UserModel.fromEntity(user));
    return user;
  }

  @override
  Future<void> updateUser(User user) async {
    final model = UserModel.fromEntity(user);
    await datasource.saveUser(model);
  }

  // ------------------------------------------------
  // LEADERBOARD
  // ------------------------------------------------

  @override
  Future<List<User>> fetchAllUsers() async {
    final models = await datasource.fetchAllUsers();
    return models.map((m) => m.toEntity()).toList();
  }

  @override
  Future<List<User>> getLeaderboard() async {
    final users = await fetchAllUsers();
    users.sort((a, b) => b.xp.compareTo(a.xp));
    return users;
  }

  // ------------------------------------------------
  // BADGES
  // ------------------------------------------------

  @override
  Future<List<Badge>> getAllBadges() async {
    final models = await datasource.getAllBadges();
    return models.map((m) => m.toEntity()).toList();
  }
}
