
import 'package:dog_datting_client/db/heath/PerType.dart';
import 'package:dog_datting_client/repo/Constance.dart';
import 'package:hive/hive.dart';

part 'Medication.g.dart';

@HiveType(typeId: MEDICARION_TYPE_DB_ID)
class Medication {
  @HiveField(1)
  String animalUid;
  @HiveField(2)
  String medicine;
  @HiveField(3)
  int initTime;
  @HiveField(4)
  String note;
  @HiveField(6)
  List<String> fileUuids = [];
  @HiveField(7)
  bool reminder;

  @HiveField(8)
  bool oneTime;

  @HiveField(12)
  String uid;

  @HiveField(9)
  PerType type;

  @HiveField(10)
  int delay;

  @HiveField(11)
  String dosage;

  Medication(
      {required this.animalUid,
      required this.medicine,
      required this.initTime,
      this.oneTime = true,
      this.note = "",
      required this.fileUuids,
      this.reminder = true,
      required this.uid,
      this.type = PerType.Day,
      this.delay = 0,
      this.dosage = ""});
}
