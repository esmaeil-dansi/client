import 'package:dog_datting_client/utils/constance.dart';
import 'package:hive/hive.dart';

part 'AnimalType.g.dart';

@HiveType(typeId: ANIMAL_TYPE_DB_ID)
enum AnimalType {
  @HiveField(0)
  CAT,
  @HiveField(1)
  DOG,
  @HiveField(2)
  HORSE,
  @HiveField(5)
  RABBIT,
}
