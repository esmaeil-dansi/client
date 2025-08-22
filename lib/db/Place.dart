import 'package:dog_datting_client/db/Location.dart';
import 'package:dog_datting_client/models/PlaceType.dart';
import 'package:dog_datting_client/utils/constance.dart';
import 'package:hive/hive.dart';

part 'Place.g.dart';

@HiveType(typeId: PLACE_TYPE_DB_ID)
class Place {
  @HiveField(1)
  String name;

  @HiveField(2)
  bool submitted;

  @HiveField(3)
  String owner;

  @HiveField(4)
  Location location;

  @HiveField(5)
  List<String> fileUuids;

  @HiveField(6)
  int rate;

  @HiveField(7)
  String description;

  @HiveField(8)
  int id;

  @HiveField(9)
  String packetId;

  @HiveField(10)
  Location? locationInfo;

  @HiveField(11)
  List<PlaceType> type;

  @HiveField(12)
  String phone;

  @HiveField(13)
  String requester;

  @HiveField(14)
  String address;

  Place(
      {required this.name,
      this.submitted = false,
      this.owner = "",
      this.packetId = "",
      required this.location,
      required this.address,
      required this.fileUuids,
      this.rate = 0,
      required this.phone,
      this.type = const [],
      this.locationInfo,
      this.description = "",
      this.requester = "",
      this.id = 0});

  Map<String, dynamic> toJson(String fileUuid, String email, String requester) {
    Map<String, dynamic> res = {
      "name": name,
      "phone": phone,
      "requester": requester,
      "address": address,
      "email": email,
      "location": location.toJson(),
      "fileUuid": fileUuid,
      "type": type.map((e) => e.name).join(","),
      "description": description
    };
    if (locationInfo != null) {
      res["locationInfo"] = locationInfo!.toJson();
    }
    return res;
  }

  static Place? fromJson(dynamic data) {
    try {
      return Place(
        submitted: true,
        name: data["name"],
        address: data["address"],
        type: (data["type"]
            .toString()
            .split(",")
            .where((element) => element.isNotEmpty)
            .map((e) =>
                PlaceType.values.firstWhere((element) => element.name == e))
            .toList()),
        description: data["description"],
        fileUuids: _extractFilePath(data["fileUuids"]),
        locationInfo: data["locationInfo"] != null
            ? Location.fromJson(data["locationInfo"])
            : null,
        owner: data["owner"],
        phone: data["phone"],
        requester: data["requester"],
        id: data["id"] as int,
        location: Location.fromJson(data["location"]),
      );
    } catch (e) {
      print(e);
      return null;
    }
  }

  static List<String> _extractFilePath(List<dynamic> p) {
    List<String> uuids = [];
    List<dynamic> u = p;
    for (var element in u) {
      uuids.add(element.toString());
    }

    return uuids;
  }
}
