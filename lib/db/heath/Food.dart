import 'package:dog_datting_client/db/heath/FoodType.dart';
import 'package:dog_datting_client/repo/Constance.dart';
import 'package:hive/hive.dart';

part 'Food.g.dart';

@HiveType(typeId: Food_DB_ID)
class Food {
  @HiveField(1)
  String animalUid;
  @HiveField(2)
  String foodName;
  @HiveField(3)
  int initTime;
  @HiveField(4)
  int endTime;
  @HiveField(5)
  String note;
  @HiveField(6)
  List<String> fileUuids = [];
  @HiveField(7)
  bool reminder;

  @HiveField(8)
  String uid;
  @HiveField(9)
  FoodType type;
  @HiveField(10)
  bool onTime;

  @HiveField(11)
  List<int> daily = [];

  @HiveField(12)
  int amount;

  Food(
      {required this.animalUid,
      required this.foodName,
      required this.initTime,
      required this.endTime,
      this.note = "",
      required this.fileUuids,
      this.reminder = true,
      required this.uid,
      this.onTime = true,
      this.type = FoodType.Dry_Food,
      this.amount = 1,
      required this.daily});
}
