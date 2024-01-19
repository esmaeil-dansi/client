import 'package:dog_datting_client/db/AdminRequestType.dart';
import 'package:dog_datting_client/db/Doctor.dart';
import 'package:dog_datting_client/db/Place.dart';
import 'package:dog_datting_client/db/Shop.dart';
import 'package:dog_datting_client/utils/constance.dart';
import 'package:hive/hive.dart';

part 'AdminRequest.g.dart';

@HiveType(typeId: Admin_Request_DB_ID)
class AdminRequest {
  @HiveField(0)
  int id;

  @HiveField(1)
  String requester;

  @HiveField(2)
  int time;

  @HiveField(3)
  Place? place;

  @HiveField(4)
  Shop? shop;

  @HiveField(5)
  Doctor? doctor;

  @HiveField(6)
  AdminRequestType type;

  AdminRequest(
      {this.id = 0,
      this.requester = "",
      this.time = 0,
      this.place,
      this.shop,
      this.doctor,
      required this.type});

  factory AdminRequest.fromJson(Map<String, dynamic> json) => AdminRequest(
      type: AdminRequestType.values
          .where((element) => element.name == json["type"])
          .first,
      place: json["place"] != null ? Place.fromJson(json["place"]) : null,
      shop: json["shop"] != null ? Shop.fromJson(json["shop"]) : null,
      doctor: json["doctor"] != null ? Doctor.fromJson(json["doctor"]) : null,
      requester: json["requester"],
      id: json["id"],
      time: json["time"]);
}
