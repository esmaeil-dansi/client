import 'package:dog_datting_client/db/Location.dart';
import 'package:dog_datting_client/repo/Constance.dart';
import 'package:hive/hive.dart';

part 'VetVisits.g.dart';

@HiveType(typeId: Vetvisit_DB_ID)
class VetVisits {
  @HiveField(1)
  String animalUid;
  @HiveField(2)
  String vaccine;
  @HiveField(3)
  int time;

  @HiveField(5)
  String note;
  @HiveField(6)
  List<String> fileUuids = [];
  @HiveField(7)
  bool reminder;
  @HiveField(8)
  String uid;
  @HiveField(9)
  double costs;

  @HiveField(11)
  String reason;

  @HiveField(10)
  Location location;

  VetVisits(
      {required this.animalUid,
      required this.vaccine,
      required this.time,
      this.costs = 0.0,
      required this.location,
      this.note = "",
      required this.fileUuids,
      this.reminder = true,
      required this.uid,
      this.reason = ""});
}
