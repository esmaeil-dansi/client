import 'package:dog_datting_client/repo/Constance.dart';
import 'package:hive/hive.dart';

part 'Doctor.g.dart';

@HiveType(typeId: DOCTOR_DB_ID)
class Doctor {
  @HiveField(0)
  String id;

  @HiveField(1)
  double rate;

  @HiveField(2)
  String description;

  @HiveField(3)
  String info;

  @HiveField(4)
  String name;

  @HiveField(5)
  String avatarId;

  Doctor(
      {required this.id,
      required this.rate,
      required this.description,
      required this.info,
      required this.avatarId,
      required this.name});
}
