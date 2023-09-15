import 'package:dog_datting_client/db/AnimalSex.dart';
import 'package:dog_datting_client/db/AnimalType.dart';
import 'package:dog_datting_client/repo/Constance.dart';

import 'package:hive/hive.dart';

part 'Animal.g.dart';

@HiveType(typeId: ANIMAL_DB_ID)
class Animal {
  @HiveField(8)
  String owner;

  @HiveField(0)
  int id;

  @HiveField(13)
  String uid;

  @HiveField(1)
  String name;

  @HiveField(2)
  AnimalType type;

  @HiveField(3)
  String breed;

  @HiveField(4)
  int birthDay;

  @HiveField(5)
  AnimalSex sex;

  @HiveField(6)
  String avatarId;

  @HiveField(7)
  String description;

  @HiveField(10)
  bool passed;

  @HiveField(9)
  int death;

  @HiveField(11)
  bool neutered;

  @HiveField(12)
  bool lose;

  Animal(
      {this.id = 0,
      this.name = "",
      this.type = AnimalType.CAT,
      this.owner = "",
      this.breed = "",
      this.birthDay = 0,
      this.death = 0,
      this.uid = "",
      this.neutered = false,
      this.avatarId = "",
      this.passed = false,
      this.description = "",
      this.lose = false,
      this.sex = AnimalSex.FEMALE});

  Map<String, dynamic> toJson() => {
        'owner': owner,
        'name': name,
        'description': description,
        'type': type.name,
        'avatarId': avatarId,
        'breed': breed,
        "sex": sex.name,
        "passed": passed,
        "death": death,
        "birthDay": birthDay,
        "neutered": neutered,
        "lose": lose,
        "id": id
      };
}
