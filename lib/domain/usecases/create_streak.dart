// lib/domain/usecases/create_streak.dart
import '../entities/streak.dart';
import '../repositories/streak_repository.dart';

class CreateStreak {
  final StreakRepository repository;
  CreateStreak(this.repository);

  Future<void> call(Streak streak) => repository.createStreak(streak);
}
