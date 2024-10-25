import 'package:dog_datting_client/utils/constance.dart';
import 'package:hive/hive.dart';
import 'package:json_annotation/json_annotation.dart';

part 'DiseasePattern.g.dart';

@HiveType(typeId: DiseasePattern_DB_ID)
@JsonSerializable()
class DiseasePattern {
  @HiveField(1)
  String animalUid;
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
  List<String> symptoms = [];
  @HiveField(8)
  String uid;
  @HiveField(9)
  String? fileUuid;
  @HiveField(10)
  int id;

  DiseasePattern(
      {required this.animalUid,
      required this.initTime,
      required this.endTime,
      this.note = "",
      this.fileUuid,
      this.fileUuids,
      required this.symptoms,
      required this.id,
      required this.uid});

  factory DiseasePattern.fromJson(Map<String, dynamic> json) =>
      _$DiseasePatternFromJson(json);

  Map<String, dynamic> toJson() => _$DiseasePatternToJson(this);
}
