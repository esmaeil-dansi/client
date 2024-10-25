import 'package:dog_datting_client/utils/constance.dart';
import 'package:hive/hive.dart';
import 'package:json_annotation/json_annotation.dart';

part 'Diary.g.dart';

@HiveType(typeId: Dairy_DB_ID)
@JsonSerializable()
class Diary {
  @HiveField(1)
  String animalUid;
  @HiveField(2)
  String title;
  @HiveField(3)
  int initTime;
  @HiveField(5)
  String note;
  @HiveField(6)
  @JsonKey(includeFromJson: false, includeToJson: false)
  List<String>? fileUuids = [];

  @HiveField(8)
  String uid;

  @HiveField(9)
  String fileUuid;
  @HiveField(10)
  int id;

  Diary(
      {required this.animalUid,
      required this.title,
      required this.initTime,
      this.note = "",
      this.fileUuids,
      this.fileUuid = "",
      required this.id,
      required this.uid});

  factory Diary.fromJson(Map<String, dynamic> json) => _$DiaryFromJson(json);

  Map<String, dynamic> toJson() => _$DiaryToJson(this);
}
