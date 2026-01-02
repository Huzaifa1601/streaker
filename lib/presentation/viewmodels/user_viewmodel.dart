import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/entities/user.dart';
import '../../domain/repositories/streak_repository.dart';

/// -------------------------------
/// STATE
/// -------------------------------
class UserState {
  final User? user;
  final bool loading;
  final String? error;

  const UserState({
    this.user,
    this.loading = false,
    this.error,
  });

  UserState copyWith({
    User? user,
    bool? loading,
    String? error,
  }) {
    return UserState(
      user: user ?? this.user,
      loading: loading ?? this.loading,
      error: error,
    );
  }
}

/// -------------------------------
/// VIEWMODEL
/// -------------------------------
class UserViewModel extends StateNotifier<UserState> {
  final StreakRepository repository;

  UserViewModel(this.repository) : super(const UserState());

  /// Load user ONCE (safe with IndexedStack)
  Future<void> load() async {
    if (state.loading || state.user != null) return;

    state = state.copyWith(loading: true, error: null);

    try {
      final user = await repository.fetchUser();

      state = state.copyWith(
        loading: false,
        user: user,
      );
    } catch (e) {
      state = state.copyWith(
        loading: false,
        error: e.toString(),
      );
    }
  }

  /// Force refresh (optional)
  Future<void> refresh() async {
    state = state.copyWith(user: null);
    await load();
  }
}
