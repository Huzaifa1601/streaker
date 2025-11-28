// lib/presentation/viewmodels/providers.dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/datasources/local_datasource.dart';
import '../../data/repositories/streak_repository_impl.dart';
import '../../domain/repositories/streak_repository.dart';
import 'streak_viewmodel.dart';
import 'user_viewmodel.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final localDatasourceProvider = Provider<LocalDatasource>((ref) {
  final ds = LocalDatasource();
  return ds;
});

final streakRepositoryProvider = Provider<StreakRepository>((ref) {
  final ds = ref.watch(localDatasourceProvider);
  return StreakRepositoryImpl(ds);
});

final streakViewModelProvider =
    StateNotifierProvider<StreakViewModel, StreakState>((ref) {
  final repo = ref.watch(streakRepositoryProvider);
  return StreakViewModel(repo);
});

final userViewModelProvider = StateNotifierProvider<UserViewModel, UserState>((
  ref,
) {
  final repo = ref.watch(streakRepositoryProvider);
  return UserViewModel(repo);
});
