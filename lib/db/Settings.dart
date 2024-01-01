
import 'package:dog_datting_client/utils/constance.dart';

import 'package:hive/hive.dart';
import 'package:json_annotation/json_annotation.dart';

part 'Settings.g.dart';

@HiveType(typeId: Settings_DB_ID)
@JsonSerializable()
class Settings {
  @HiveField(0)
  bool showAd;

  @HiveField(1)
  int adLoadingTimer;

  Settings({this.showAd = true, this.adLoadingTimer = 10});

  factory Settings.fromJson(Map<String, dynamic> json) =>
      _$SettingsFromJson(json);

  Map<String, dynamic> toJson() => _$SettingsToJson(this);
}
