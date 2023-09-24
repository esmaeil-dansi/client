import 'package:dog_datting_client/repo/Constance.dart';
import 'package:hive/hive.dart';

part 'DiseasePattern.g.dart';

@HiveType(typeId: DiseasePattern_DB_ID)
class DiseasePattern {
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
  List<String> symptoms = [];
  @HiveField(8)
  String uid;

  DiseasePattern(
      {required this.animalUid,
        required this.vaccine,
        required this.initTime,
        required this.endTime,
        this.note = "",
        required this.fileUuids,
        required this.symptoms,
        required this.uid});
}
