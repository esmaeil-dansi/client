import 'package:dog_datting_client/repo/Constance.dart';
import 'package:hive/hive.dart';

part 'Location.g.dart';

@HiveType(typeId: LOCATION_TYPE_ID)
class Location {
  @HiveField(1)
  double lat;
  @HiveField(2)
  double lon;

  Location({required this.lat, required this.lon});

  Map<String, dynamic> toJson() => {"lat": lat, "lon": lon};
}
