import 'package:dog_datting_client/db/Location.dart';
import 'package:dog_datting_client/utils/constance.dart';
import 'package:hive/hive.dart';

part 'Doctor.g.dart';

@HiveType(typeId: DOCTOR_DB_ID)
class Doctor {
  @HiveField(0)
  int id;

  @HiveField(1)
  int rate;

  @HiveField(2)
  String description;

  @HiveField(4)
  String name;

  @HiveField(5)
  String avatarInfo;

  @HiveField(3)
  String ownerId;

  @HiveField(6)
  Location location;

  @HiveField(7)
  Location? locationInfo;

  @HiveField(8)
  String locationDetails;

  Doctor({
    this.id = 0,
    required this.rate,
    required this.description,
    required this.ownerId,
    required this.avatarInfo,
    required this.name,
    this.locationDetails = "",
    this.locationInfo,
    required this.location,
  });

  Map<String, dynamic> toJson(String fileUuid) {
    Map<String, dynamic> res = {
      'ownerId': ownerId,
      'name': name,
      'description': description,
      'avatarInfo': fileUuid,
      'locationDetails': locationDetails,
      'location': location.toJson(),
    };
    if (locationInfo != null) {
      res["locationInfo"] = locationInfo!.toJson();
    }
    return res;
  }
}
