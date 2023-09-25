import 'package:dog_datting_client/db/heath/PerType.dart';
import 'package:dog_datting_client/repo/Constance.dart';
import 'package:hive/hive.dart';

part 'Deworming.g.dart';

@HiveType(typeId: Deworming_DB_ID)
class Deworming {
  @HiveField(1)
  String animalUid;
  @HiveField(2)
  String preparation;
  @HiveField(3)
  int initTime;
  @HiveField(9)
  PerType type;
  @HiveField(5)
  String note;
  @HiveField(6)
  List<String> fileUuids = [];
  @HiveField(7)
  bool reminder;

  @HiveField(8)
  String uid;

  @HiveField(10)
  int duration;

  Deworming(
      {required this.animalUid,
      required this.preparation,
      required this.initTime,
      this.type = PerType.MONTH,
      this.note = "",
      required this.fileUuids,
      required this.duration,
      this.reminder = true,
      required this.uid});
}
