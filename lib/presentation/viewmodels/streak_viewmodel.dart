import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

import '../../domain/entities/streak.dart';
import '../../domain/repositories/streak_repository.dart';

/// -------------------------------
/// STATE
/// -------------------------------
class StreakState {
  final List<Streak> streaks;
  final bool loading;
  final String? error;

  const StreakState({
    this.streaks = const [],
    this.loading = false,
    this.error,
  });

  StreakState copyWith({
    List<Streak>? streaks,
    bool? loading,
    String? error,
  }) {
    return StreakState(
      streaks: streaks ?? this.streaks,
      loading: loading ?? this.loading,
      error: error,
    );
  }
}

/// -------------------------------
/// VIEWMODEL
/// -------------------------------
class StreakViewModel extends StateNotifier<StreakState> {
  final StreakRepository repository;

  StreakViewModel(this.repository) : super(const StreakState());

  /// Load streaks ONCE (safe for IndexedStack)
  Future<void> load() async {
    if (state.loading || state.streaks.isNotEmpty) return;

    state = state.copyWith(loading: true, error: null);

    try {
      final streaks = await repository.fetchStreaks();

      state = state.copyWith(
        loading: false,
        streaks: streaks,
      );
    } catch (e) {
      state = state.copyWith(
        loading: false,
        error: e.toString(),
      );
    }
  }

  /// Create a new streak
  Future<void> create(String title, String description) async {
    final id = const Uuid().v4();

    final newStreak = Streak(
      id: id,
      title: title,
      description: description,
      createdAt: DateTime.now(),
      currentStreak: 0,
      bestStreak: 0,
      lastChecked: null,
      history: const [],
      isActive: true,
      xp: 0,
    );

    await repository.createStreak(newStreak);

    // Reload safely
    state = state.copyWith(streaks: []);
    await load();
  }

  /// Mark streak as completed
  Future<void> toggleComplete(String id) async {
    await repository.toggleComplete(id, DateTime.now());

    state = state.copyWith(streaks: []);
    await load();
  }

  /// Delete a streak
  Future<void> delete(String id) async {
    await repository.deleteStreak(id);

    state = state.copyWith(streaks: []);
    await load();
  }
}
