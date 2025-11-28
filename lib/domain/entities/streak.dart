// lib/domain/entities/streak.dart
import 'package:flutter/foundation.dart';

@immutable
class Streak {
  final String id;
  final String title;
  final String description;
  final DateTime createdAt;
  final int currentStreak; // days in a row
  final int bestStreak;
  final DateTime? lastChecked; // when last marked complete
  final List<DateTime> history; // completion dates
  final bool isActive;
  final int xp;

  const Streak({
    required this.id,
    required this.title,
    required this.description,
    required this.createdAt,
    required this.currentStreak,
    required this.bestStreak,
    this.lastChecked,
    this.history = const [],
    this.isActive = true,
    this.xp = 0,
  });

  Streak copyWith({
    String? id,
    String? title,
    String? description,
    DateTime? createdAt,
    int? currentStreak,
    int? bestStreak,
    DateTime? lastChecked,
    List<DateTime>? history,
    bool? isActive,
    int? xp,
  }) {
    return Streak(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      createdAt: createdAt ?? this.createdAt,
      currentStreak: currentStreak ?? this.currentStreak,
      bestStreak: bestStreak ?? this.bestStreak,
      lastChecked: lastChecked ?? this.lastChecked,
      history: history ?? this.history,
      isActive: isActive ?? this.isActive,
      xp: xp ?? this.xp,
    );
  }
}
