import 'package:dog_datting_client/utils/constance.dart';
import 'package:hive/hive.dart';
import 'package:json_annotation/json_annotation.dart';

part 'TimeOfDay.g.dart';

@HiveType(typeId: Time_Of_day_DB_ID)
@JsonSerializable()
class TimeOfDay {
  @HiveField(1)
  int hour;
  @HiveField(2)
  int minute;

  TimeOfDay({this.hour = 12, this.minute = 0});


  factory TimeOfDay.fromJson(Map<String, dynamic> json) => _$TimeOfDayFromJson(json);

  Map<String, dynamic> toJson() => _$TimeOfDayToJson(this);
}
