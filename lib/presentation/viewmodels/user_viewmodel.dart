// lib/presentation/viewmodels/user_viewmodel.dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/user.dart';
import '../../domain/repositories/streak_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class UserState {
  final User? user;
  final bool loading;
  final String? error;
  UserState({this.user, this.loading = false, this.error});
}

class UserViewModel extends StateNotifier<UserState> {
  final StreakRepository repository;
  UserViewModel(this.repository) : super(UserState()) {
    load();
  }

  Future<void> load() async {
    state = UserState(loading: true, user: state.user);
    try {
      final u = await repository.getUser();
      state = UserState(loading: false, user: u);
    } catch (e) {
      state = UserState(loading: false, user: null, error: e.toString());
    }
  }

  Future<void> refresh() => load();
}
