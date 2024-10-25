import 'package:dog_datting_client/db/heath/PerType.dart';
import 'package:dog_datting_client/utils/constance.dart';
import 'package:hive/hive.dart';
import 'package:json_annotation/json_annotation.dart';

part 'Medication.g.dart';

@HiveType(typeId: MEDICARION_TYPE_DB_ID)
@JsonSerializable()
class Medication {
  @HiveField(1)
  String animalUid;
  @HiveField(2)
  String medicine;
  @HiveField(3)
  int initTime;
  @HiveField(4)
  String note;
  @JsonKey(includeFromJson: false, includeToJson: false)
  @HiveField(6)
  List<String>? fileUuids = [];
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

  @HiveField(13)
  String? fileUuid;
  @HiveField(14)
  int id;

  Medication(
      {required this.animalUid,
      required this.medicine,
      required this.initTime,
      this.oneTime = true,
      this.note = "",
      this.fileUuids,
      this.reminder = true,
      required this.uid,
      this.fileUuid,
      this.type = PerType.Day,
      this.delay = 0,
      required this.id,
      this.dosage = ""});

  factory Medication.fromJson(Map<String, dynamic> json) =>
      _$MedicationFromJson(json);

  Map<String, dynamic> toJson() => _$MedicationToJson(this);
}
