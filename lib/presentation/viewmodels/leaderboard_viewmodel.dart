import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/user.dart';
import '../../domain/repositories/streak_repository.dart';

class LeaderboardState {
  final List<User> users;
  final bool loading;
  final String? error;

  LeaderboardState({
    this.users = const [],
    this.loading = false,
    this.error,
  });
}

class LeaderboardViewModel extends StateNotifier<LeaderboardState> {
  final StreakRepository repo;

  LeaderboardViewModel(this.repo) : super(LeaderboardState()) {
    loadLeaderboard();
  }

  Future<void> loadLeaderboard() async {
    state = LeaderboardState(loading: true);

    try {
      final list = await repo.getLeaderboard();
      state = LeaderboardState(users: list, loading: false);
    } catch (e) {
      state = LeaderboardState(
        loading: false,
        error: e.toString(),
      );
    }
  }
}
