import 'package:dog_datting_client/db/heath/PerType.dart';
import 'package:dog_datting_client/utils/constance.dart';
import 'package:hive/hive.dart';
import 'package:json_annotation/json_annotation.dart';

part 'Deworming.g.dart';

@HiveType(typeId: Deworming_DB_ID)
@JsonSerializable()
class Deworming {
  @HiveField(1)
  String animalUid;
  @HiveField(2)
  String preparation;
  @HiveField(3)
  int initTime;
  @HiveField(9)
  PerType type;
  @HiveField(5)
  String note;
  @HiveField(6)
  @JsonKey(includeFromJson: false, includeToJson: false)
  List<String>? fileUuids = [];
  @HiveField(7)
  bool reminder;

  @HiveField(8)
  String uid;

  @HiveField(10)
  int duration;

  @HiveField(11)
  String? fileUuid;
  @HiveField(12)
  int id;

  Deworming(
      {required this.animalUid,
      required this.preparation,
      required this.initTime,
      this.type = PerType.MONTH,
      this.note = "",
      this.fileUuid,
      this.fileUuids,
      required this.duration,
      this.reminder = true,
      required this.id,
      required this.uid});

  factory Deworming.fromJson(Map<String, dynamic> json) =>
      _$DewormingFromJson(json);

  Map<String, dynamic> toJson() => _$DewormingToJson(this);
}
