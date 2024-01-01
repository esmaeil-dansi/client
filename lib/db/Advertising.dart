import 'package:dog_datting_client/utils/constance.dart';
import 'package:hive/hive.dart';
import 'package:json_annotation/json_annotation.dart';

part 'Advertising.g.dart';

@JsonSerializable()
@HiveType(typeId: Advertising_DB_ID)
class Advertising {
  @HiveField(0)
  int id;

  @HiveField(1)
  String title;

  @HiveField(2)
  String description;
  @JsonKey(includeFromJson: false, includeToJson: false)
  @HiveField(3)
  bool isSeen;

  @HiveField(4)
  String fileUuid;

  Advertising(
      {this.id = 0,
      this.title = "",
      this.description = "",
      this.isSeen = false,
      this.fileUuid = ""});

  factory Advertising.fromJson(Map<String, dynamic> json) =>
      _$AdvertisingFromJson(json);

  Map<String, dynamic> toJson() =>
      {"description": description, "title": title, "fileUuid": fileUuid};
}
