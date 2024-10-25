import 'package:dog_datting_client/db/heath/PerType.dart';
import 'package:dog_datting_client/utils/constance.dart';
import 'package:hive/hive.dart';
import 'package:json_annotation/json_annotation.dart';

part 'TickProtection.g.dart';

@HiveType(typeId: TickProtection_DB_ID)
@JsonSerializable()
class TickProtection {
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
  String? fileUuid;
  @HiveField(11)
  int id;

  TickProtection(
      {required this.animalUid,
      required this.preparation,
      required this.initTime,
      required this.id,
      this.type = PerType.MONTH,
      this.note = "",
      this.fileUuids,
      this.fileUuid,
      this.reminder = true,
      required this.uid});

  factory TickProtection.fromJson(Map<String, dynamic> json) => _$TickProtectionFromJson(json);

  Map<String, dynamic> toJson() => _$TickProtectionToJson(this);
}
