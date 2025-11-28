// lib/domain/usecases/get_all_streaks.dart
import '../entities/streak.dart';
import '../repositories/streak_repository.dart';

class GetAllStreaks {
  final StreakRepository repository;
  GetAllStreaks(this.repository);

  Future<List<Streak>> call() => repository.getAllStreaks();
}
