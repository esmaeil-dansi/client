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

  @HiveField(9)
  String phoneNumber = "";

  @HiveField(10)
  String address = "";

  Doctor({
    this.id = 0,
    required this.rate,
    required this.description,
    required this.avatarInfo,
    required this.name,
    required this.phoneNumber,
    this.locationDetails = "",
    this.ownerId = "",
    this.address = "",
    this.locationInfo,
    required this.location,
  });

  Map<String, dynamic> toJson(String fileUuid,
          {String email = "", String requester = ""}) =>
      {
        'phone': phoneNumber,
        'requester': requester,
        'email': email,
        'name': name,
        'description': description,
        'avatarInfo': fileUuid,
        'locationDetails': locationDetails,
        'location': location.toJson(),
        'address': address,
      };

  static Doctor? fromJson(dynamic element) {
    try {
      Doctor doctor = Doctor(
          id: element["id"] as int,
          ownerId: element["ownerId"] as String,
          phoneNumber: element["phone"] as String,
          name: element["name"] as String,
          rate: element["rate"] as int,
          // address: element["loca"],
          locationDetails: element["locationDetails"] ?? "",
          location: Location.fromJson(element["location"]),
          avatarInfo: element["avatarInfo"] as String,
          description: element["description"] as String);
      if (element["locationInfo"] != null) {
        doctor.locationInfo = Location.fromJson(element["locationInfo"]);
      }
      return doctor;
    } catch (_) {}
    return null;
  }
}
