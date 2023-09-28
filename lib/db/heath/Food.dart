import 'package:dog_datting_client/db/heath/FoodType.dart';
import 'package:dog_datting_client/repo/Constance.dart';
import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:json_annotation/json_annotation.dart';

part 'Food.g.dart';

@HiveType(typeId: Food_DB_ID)
@JsonSerializable()
class Food {
  @HiveField(1)
  String animalUid;
  @HiveField(2)
  String foodName;
  @HiveField(3)
  int initTime;

  @HiveField(5)
  String note;
  @JsonKey(includeFromJson: false, includeToJson: false)
  @HiveField(6)
  List<String>? fileUuids = [];
  @HiveField(7)
  bool reminder;

  @HiveField(8)
  String uid;
  @HiveField(9)
  FoodType type;
  @HiveField(10)
  bool onTime;

  @HiveField(11)
  List<TimeOfDay> daily = [];

  @HiveField(12)
  int amount;

  @HiveField(13)
  String? fileUuid;

  Food(
      {required this.animalUid,
      required this.foodName,
      required this.initTime,
      this.note = "",
      this.fileUuids,
      this.reminder = true,
      required this.uid,
      this.fileUuid,
      this.onTime = true,
      this.type = FoodType.Dry_Food,
      this.amount = 1,
      required this.daily});

  factory Food.fromJson(Map<String, dynamic> json) => _$FoodFromJson(json);

  Map<String, dynamic> toJson() => _$FoodToJson(this);

}


extension on TimeOfDay {

  factory  TimeOfDay.fromJson(Map<String, dynamic> json) => TimeOfDay(
    hour: json['hour'] as int,
    minute: json['minute'] as int,

  );
  Map<String, dynamic> toJson(TimeOfDay instance) => <String, dynamic>{
    'hour': instance.hour,
    'minute': instance.minute,
  };
}


const TimeOfDayJsonKey =
JsonKey(fromJson:, toJson: messageToJson);