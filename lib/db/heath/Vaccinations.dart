import 'package:dog_datting_client/utils/constance.dart';
import 'package:hive/hive.dart';
import 'package:json_annotation/json_annotation.dart';

part 'Vaccinations.g.dart';

@HiveType(typeId: VACCINE_TYPE_DB_ID)
@JsonSerializable()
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
  @JsonKey(includeFromJson: false, includeToJson: false)
  List<String>? fileUuids = [];
  @HiveField(7)
  bool reminder;

  @HiveField(8)
  String uid;

  @HiveField(9)
  String? fileUuid;

  @HiveField(10)
  int id;

  Vaccinations(
      {required this.animalUid,
      required this.vaccine,
      required this.initTime,
      required this.endTime,
      this.note = "",
      this.fileUuids,
      this.fileUuid,
      this.reminder = true,
      required this.id,
      required this.uid});

  factory Vaccinations.fromJson(Map<String, dynamic> json) =>
      _$VaccinationsFromJson(json);

  Map<String, dynamic> toJson() => _$VaccinationsToJson(this);
}
