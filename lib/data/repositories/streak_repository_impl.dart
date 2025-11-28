// lib/data/repositories/streak_repository_impl.dart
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

  @override
  Future<void> createStreak(Streak streak) async {
    final model = StreakModel.fromEntity(streak);
    await datasource.saveStreak(model);
  }

  @override
  Future<void> deleteStreak(String id) => datasource.deleteStreak(id);

  @override
  Future<List<Streak>> getAllStreaks() async {
    final models = await datasource.fetchAllStreaks();
    return models.map((m) => m.toEntity()).toList();
  }

  @override
  Future<void> updateStreak(Streak streak) async {
    final model = StreakModel.fromEntity(streak);
    await datasource.saveStreak(model);
  }

  @override
  Future<void> toggleComplete(String id, DateTime date) async {
    final box = datasource.streaks;
    final model = box.get(id);
    if (model == null) return;
    // prevent duplicate for same date
    final day = DateTime(date.year, date.month, date.day);
    if (model.history.any(
      (d) => d.year == day.year && d.month == day.month && d.day == day.day,
    )) {
      // already marked
      return;
    }

    // if lastChecked is yesterday, increment currentStreak
    final last = model.lastChecked;
    final yesterday = DateTime(
      date.year,
      date.month,
      date.day,
    ).subtract(Duration(days: 1));
    int newCurrent = 1;
    int newBest = model.bestStreak;
    if (last != null) {
      final lastDay = DateTime(last.year, last.month, last.day);
      if (lastDay == yesterday) {
        newCurrent = model.currentStreak + 1;
      } else {
        newCurrent = 1;
      }
    }

    if (newCurrent > newBest) newBest = newCurrent;

    final newHistory = List<DateTime>.from(model.history)..add(day);

    model.currentStreak = newCurrent;
    model.bestStreak = newBest;
    model.lastChecked = date;
    model.history = newHistory;
    model.xp = model.xp + 10; // grant XP for completing
    await model.save();

    // update user xp too
    final userModel = await datasource.fetchUser();
    if (userModel != null) {
      userModel.xp = userModel.xp + 10;
      // level up logic: every 100 xp -> level
      if (userModel.xp >= userModel.level * 100) {
        userModel.level = userModel.level + 1;
      }
      await userModel.save();
    }
  }

  @override
  Future<User> getUser() async {
    final model = await datasource.fetchUser();
    if (model != null) return model.toEntity();
    final defaultUser = User(id: 'user_1', name: 'You');
    final modelToSave = UserModel.fromEntity(defaultUser);
    await datasource.saveUser(modelToSave);
    return defaultUser;
  }

  @override
  Future<void> updateUser(User u) async {
    final model = UserModel.fromEntity(u);
    await datasource.saveUser(model);
  }

  @override
  Future<List<Badge>> getAllBadges() async {
    final models = await datasource.getAllBadges();
    return models.map((m) => m.toEntity()).toList();
  }
}
