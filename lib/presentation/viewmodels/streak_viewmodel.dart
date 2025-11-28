// lib/presentation/viewmodels/streak_viewmodel.dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import '../../domain/entities/streak.dart';
import '../../domain/repositories/streak_repository.dart';
import '../../data/models/streak_model.dart' as sm;
import 'package:flutter_riverpod/flutter_riverpod.dart';

class StreakState {
  final List<Streak> streaks;
  final bool loading;
  final String? error;

  StreakState({this.streaks = const [], this.loading = false, this.error});
}

class StreakViewModel extends StateNotifier<StreakState> {
  final StreakRepository repository;
  StreakViewModel(this.repository) : super(StreakState()) {
    load();
  }

  Future<void> load() async {
    state = StreakState(loading: true, streaks: state.streaks);
    try {
      final all = await repository.getAllStreaks();
      state = StreakState(loading: false, streaks: all);
    } catch (e, st) {
      state = StreakState(loading: false, streaks: [], error: e.toString());
    }
  }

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
      history: [],
      isActive: true,
      xp: 0,
    );
    await repository.createStreak(newStreak);
    await load();
  }

  Future<void> toggleComplete(String id) async {
    await repository.toggleComplete(id, DateTime.now());
    await load();
  }

  Future<void> delete(String id) async {
    await repository.deleteStreak(id);
    await load();
  }
}
