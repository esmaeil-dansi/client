import 'package:dog_datting_client/utils/constance.dart';
import 'package:hive/hive.dart';
import 'package:json_annotation/json_annotation.dart';

part 'Weight.g.dart';

@HiveType(typeId: Weight_DB_ID)
@JsonSerializable()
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
  @JsonKey(includeFromJson: false, includeToJson: false)
  List<String>? fileUuids = [];

  @HiveField(8)
  String uid;

  @HiveField(9)
  String? fileUuid;

  @HiveField(10)
  int id;

  Weight({
    required this.animalUid,
    required this.weight,
    required this.time,
    required this.id,
    this.note = "",
    this.fileUuids,
    this.fileUuid,
    required this.uid,
  });

  factory Weight.fromJson(Map<String, dynamic> json) => _$WeightFromJson(json);

  Map<String, dynamic> toJson() => _$WeightToJson(this);
}
