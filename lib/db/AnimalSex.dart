import 'package:dog_datting_client/utils/constance.dart';
import 'package:hive/hive.dart';

part 'AnimalSex.g.dart';

@HiveType(typeId: ANIMAL_SEX_DB_ID)
enum AnimalSex {
  @HiveField(0)
  FEMALE,
  @HiveField(1)
  MALE,
}
