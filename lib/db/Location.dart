import 'package:dog_datting_client/utils/constance.dart';
import 'package:hive/hive.dart';
import 'package:json_annotation/json_annotation.dart';

part 'Location.g.dart';

@HiveType(typeId: LOCATION_TYPE_ID)
@JsonSerializable()
class Location {
  @HiveField(1)
  double lat;
  @HiveField(2)
  double lon;

  Location({required this.lat, required this.lon});
  factory Location.fromJson(Map<String, dynamic> json) =>  _$LocationFromJson(json);

  Map<String, dynamic> toJson() => _$LocationToJson(this);
}
