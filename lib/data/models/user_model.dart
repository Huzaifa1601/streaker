// lib/data/models/user_model.dart
import 'package:hive/hive.dart';
import '../../domain/entities/user.dart';
import 'badge_model.dart';

part 'user_model.g.dart';

@HiveType(typeId: 2)
class UserModel extends HiveObject {
  @HiveField(0)
  String id;
  @HiveField(1)
  String name;
  @HiveField(2)
  int level;
  @HiveField(3)
  int xp;
  @HiveField(4)
  List<BadgeModel> badges;

  UserModel({
    required this.id,
    required this.name,
    required this.level,
    required this.xp,
    required this.badges,
  });

  factory UserModel.fromEntity(User u) {
    return UserModel(
      id: u.id,
      name: u.name,
      level: u.level,
      xp: u.xp,
      badges: u.badges.map((b) => BadgeModel.fromEntity(b)).toList(),
    );
  }

  User toEntity() {
    return User(
      id: id,
      name: name,
      level: level,
      xp: xp,
      badges: badges.map((bm) => bm.toEntity()).toList(),
    );
  }
}
