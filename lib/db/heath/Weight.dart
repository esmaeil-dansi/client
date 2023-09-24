
import 'package:dog_datting_client/repo/Constance.dart';
import 'package:hive/hive.dart';

part 'Weight.g.dart';

@HiveType(typeId: Weight_DB_ID)
class Weight {
  @HiveField(1)
  String animalUid;
  @HiveField(2)
  int weight;
  @HiveField(3)
  int time;

  @HiveField(5)
  String note;
  @HiveField(6)
  List<String> fileUuids = [];

  @HiveField(8)
  String uid;

  Weight({
    required this.animalUid,
    required this.weight,
    required this.time,
    this.note = "",
    required this.fileUuids,
    required this.uid,
  });
}
