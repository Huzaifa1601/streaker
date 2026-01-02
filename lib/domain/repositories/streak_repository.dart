import '../entities/streak.dart';
import '../entities/badge.dart';
import '../entities/user.dart';

abstract class StreakRepository {
  // ------------------------------------------------
  // USER
  // ------------------------------------------------

  /// Used by UserViewModel
  Future<User> fetchUser();

  /// Legacy compatibility
  Future<User> getUser();

  Future<void> updateUser(User user);

  // ------------------------------------------------
  // STREAKS
  // ------------------------------------------------

  /// Used by StreakViewModel
  Future<List<Streak>> fetchStreaks();

  /// Legacy compatibility
  Future<List<Streak>> getAllStreaks();

  Future<void> createStreak(Streak streak);
  Future<void> updateStreak(Streak streak);
  Future<void> deleteStreak(String id);
  Future<void> toggleComplete(String id, DateTime date);

  // ------------------------------------------------
  // LEADERBOARD
  // ------------------------------------------------

  Future<List<User>> fetchAllUsers();
  Future<List<User>> getLeaderboard();

  // ------------------------------------------------
  // BADGES
  // ------------------------------------------------

  Future<List<Badge>> getAllBadges();
}
