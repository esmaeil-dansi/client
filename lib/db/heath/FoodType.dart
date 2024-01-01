import 'package:dog_datting_client/utils/constance.dart';
import 'package:hive/hive.dart';

part 'FoodType.g.dart';

@HiveType(typeId: FOOD_TYPE_DB_ID)
enum FoodType {
  @HiveField(0)
  Dry_Food,
  @HiveField(1)
  Wet_Food,
  @HiveField(2)
  BARF,
  @HiveField(3)
  Mixed_Food,
  @HiveField(4)
  Bland_Diet,
  @HiveField(5)
  Other_Food,
}
