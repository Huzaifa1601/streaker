// lib/data/models/badge_model.dart
import 'package:hive/hive.dart';
import '../../domain/entities/badge.dart';

part 'badge_model.g.dart';

@HiveType(typeId: 1)
class BadgeModel extends HiveObject {
  @HiveField(0)
  String id;
  @HiveField(1)
  String title;
  @HiveField(2)
  String description;
  @HiveField(3)
  DateTime earnedAt;
  @HiveField(4)
  String iconKey;

  BadgeModel({
    required this.id,
    required this.title,
    required this.description,
    required this.earnedAt,
    required this.iconKey,
  });

  factory BadgeModel.fromEntity(Badge b) {
    return BadgeModel(
      id: b.id,
      title: b.title,
      description: b.description,
      earnedAt: b.earnedAt,
      iconKey: b.iconKey,
    );
  }

  Badge toEntity() {
    return Badge(
      id: id,
      title: title,
      description: description,
      earnedAt: earnedAt,
      iconKey: iconKey,
    );
  }
}
