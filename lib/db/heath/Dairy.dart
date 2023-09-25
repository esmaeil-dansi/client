
import 'package:dog_datting_client/repo/Constance.dart';
import 'package:hive/hive.dart';

part 'Dairy.g.dart';

@HiveType(typeId: Dairy_DB_ID)
class Diary {
  @HiveField(1)
  String animalUid;
  @HiveField(2)
  String title;
  @HiveField(3)
  int initTime;

  @HiveField(5)
  String note;
  @HiveField(6)
  List<String> fileUuids = [];


  @HiveField(8)
  String uid;

  Diary(
      {required this.animalUid,
        required this.title,
        required this.initTime,
        this.note = "",
        required this.fileUuids,
        required this.uid});
}
