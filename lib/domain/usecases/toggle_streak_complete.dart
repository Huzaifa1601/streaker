// lib/domain/usecases/toggle_streak_complete.dart
import '../repositories/streak_repository.dart';

class ToggleStreakComplete {
  final StreakRepository repository;
  ToggleStreakComplete(this.repository);

  Future<void> call(String id, DateTime date) =>
      repository.toggleComplete(id, date);
}
