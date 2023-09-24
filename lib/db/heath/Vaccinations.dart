import 'package:dog_datting_client/repo/Constance.dart';
import 'package:hive/hive.dart';

part 'Vaccinations.g.dart';

@HiveType(typeId: VACCINE_TYPE_DB_ID)
class Vaccinations {
  @HiveField(1)
  String animalUid;
  @HiveField(2)
  String vaccine;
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

  Vaccinations(
      {required this.animalUid,
      required this.vaccine,
      required this.initTime,
      required this.endTime,
      this.note = "",
      required this.fileUuids,
      this.reminder = true,
      required this.uid});
}
