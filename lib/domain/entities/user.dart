// lib/domain/entities/user.dart
import 'package:flutter/foundation.dart';
import 'badge.dart';

@immutable
class User {
  final String id;
  final String name;
  final int level;
  final int xp;
  final List<Badge> badges;

  const User({
    required this.id,
    required this.name,
    this.level = 1,
    this.xp = 0,
    this.badges = const [],
  });

  User copyWith({
    String? id,
    String? name,
    int? level,
    int? xp,
    List<Badge>? badges,
  }) {
    return User(
      id: id ?? this.id,
      name: name ?? this.name,
      level: level ?? this.level,
      xp: xp ?? this.xp,
      badges: badges ?? this.badges,
    );
  }
}
