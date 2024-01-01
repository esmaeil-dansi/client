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

  AdminRequest({
    this.id = 0,
    this.requester = "",
    this.time = 0,
    this.place,
    this.shop,
  });

  factory AdminRequest.fromJson(Map<String, dynamic> json) => AdminRequest(
      place: json["place"] != null ? Place.fromJson(json["place"]) : null,
      shop: json["shop"] != null ? Shop.fromJson(json["shop"]) : null,
      requester: json["requester"],
      id: json["id"],
      time: json["time"]);
}
