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
  PlaceType type;

  Place(
      {required this.name,
      this.submitted = false,
      required this.owner,
      this.packetId = "",
      required this.location,
      required this.fileUuids,
      this.rate = 0,
      this.type = PlaceType.ALL,
      this.locationInfo,
      this.description = "",
      this.id = 0});

  Map<String, dynamic> toJson(String fileUuid) {
    Map<String, dynamic> res = {
      "name": name,
      "owner": owner,
      "location": location.toJson(),
      "fileUuid": fileUuid,
      "type": type.name,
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
        type: PlaceType.values
            .where((element) => element.name == data["type"])
            .first,
        description: data["description"],
        fileUuids: _extractFilePath(data["fileUuids"]),
        locationInfo: data["locationInfo"] != null
            ? Location.fromJson(data["locationInfo"])
            : null,
        owner: data["owner"],
        id: data["id"] as int,
        location: Location.fromJson(data["location"]),
        // rate: data["rate"] as int,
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
