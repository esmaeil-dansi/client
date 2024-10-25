import 'package:dog_datting_client/db/Location.dart';
import 'package:dog_datting_client/utils/constance.dart';
import 'package:hive/hive.dart';
import 'package:json_annotation/json_annotation.dart';

part 'VetVisits.g.dart';

@HiveType(typeId: Vetvisit_DB_ID)
@JsonSerializable()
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
  @JsonKey(includeFromJson: false, includeToJson: false)
  List<String>? fileUuids = [];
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
  @HiveField(12)
  String? fileUuid;
  @HiveField(13)
  int id;

  VetVisits(
      {required this.animalUid,
      required this.vaccine,
      required this.time,
      required this.id,
      this.costs = 0.0,
      required this.location,
      this.note = "",
      this.fileUuids,
      this.fileUuid,
      this.reminder = true,
      required this.uid,
      this.reason = ""});

  factory VetVisits.fromJson(Map<String, dynamic> json) => _$VetVisitsFromJson(json);

  Map<String, dynamic> toJson() => _$VetVisitsToJson(this);
}
