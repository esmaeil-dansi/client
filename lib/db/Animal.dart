import 'package:dog_datting_client/db/AnimalType.dart';
import 'package:dog_datting_client/repo/Constance.dart';

import 'package:hive/hive.dart';

part 'Animal.g.dart';

@HiveType(typeId: ANIMAL_DB_ID)
class Animal {
  @HiveField(0)
  int id;

  @HiveField(1)
  String name;

  @HiveField(2)
  AnimalType type;

  @HiveField(3)
  int ownerId;

  @HiveField(5)
  bool isDeleted;

  @HiveField(6)
  int createTime;

  Animal(
      {required this.id,
      required this.name,
      required this.type,
      required this.ownerId,
      required this.createTime,
      this.isDeleted = false});
}
