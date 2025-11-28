// lib/domain/repositories/streak_repository.dart
import '../entities/streak.dart';
import '../entities/badge.dart';
import '../entities/user.dart';

abstract class StreakRepository {
  Future<List<Streak>> getAllStreaks();
  Future<void> createStreak(Streak streak);
  Future<void> updateStreak(Streak streak);
  Future<void> deleteStreak(String id);
  Future<void> toggleComplete(String id, DateTime date);
  Future<User> getUser();
  Future<void> updateUser(User u);
  Future<List<Badge>> getAllBadges();
}
