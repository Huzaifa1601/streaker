// lib/data/models/streak_model.dart
import 'package:hive/hive.dart';
import '../../domain/entities/streak.dart';

part 'streak_model.g.dart';

// We will register adapter manually; include typeId 0.
@HiveType(typeId: 0)
class StreakModel extends HiveObject {
  @HiveField(0)
  String id;

  @HiveField(1)
  String title;

  @HiveField(2)
  String description;

  @HiveField(3)
  DateTime createdAt;

  @HiveField(4)
  int currentStreak;

  @HiveField(5)
  int bestStreak;

  @HiveField(6)
  DateTime? lastChecked;

  @HiveField(7)
  List<DateTime> history;

  @HiveField(8)
  bool isActive;

  @HiveField(9)
  int xp;

  StreakModel({
    required this.id,
    required this.title,
    required this.description,
    required this.createdAt,
    required this.currentStreak,
    required this.bestStreak,
    required this.lastChecked,
    required this.history,
    required this.isActive,
    required this.xp,
  });

  factory StreakModel.fromEntity(Streak s) {
    return StreakModel(
      id: s.id,
      title: s.title,
      description: s.description,
      createdAt: s.createdAt,
      currentStreak: s.currentStreak,
      bestStreak: s.bestStreak,
      lastChecked: s.lastChecked,
      history: s.history,
      isActive: s.isActive,
      xp: s.xp,
    );
  }

  Streak toEntity() {
    return Streak(
      id: id,
      title: title,
      description: description,
      createdAt: createdAt,
      currentStreak: currentStreak,
      bestStreak: bestStreak,
      lastChecked: lastChecked,
      history: history,
      isActive: isActive,
      xp: xp,
    );
  }
}
