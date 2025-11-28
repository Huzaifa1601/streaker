// lib/domain/entities/badge.dart
import 'package:flutter/foundation.dart';

@immutable
class Badge {
  final String id;
  final String title;
  final String description;
  final DateTime earnedAt;
  final String iconKey; // used by UI to select an icon

  const Badge({
    required this.id,
    required this.title,
    required this.description,
    required this.earnedAt,
    required this.iconKey,
  });
}
