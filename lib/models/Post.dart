import 'package:dog_datting_client/db/PostType.dart';

import '../db/Location.dart';

class Post {
  String ownerId;

  String title;

  String description;

  PostType type;

  String fileUuid;

  Location location;

  Location? locationInfo;

  List<String> topics;

  Post(
      {required this.ownerId,
      required this.title,
      required this.location,
      required this.description,
      required this.type,
      required this.topics,
      required this.fileUuid,
      this.locationInfo});

  Map<String, dynamic> toJson() {
    Map<String, dynamic> res = {
      'ownerId': ownerId,
      'title': title,
      'description': description,
      'type': type.toString(),
      'fileUuid': fileUuid,
      'topics': topics,
      'location': location.toJson(),
    };
    if (locationInfo != null) {
      res["locationInfo"] = locationInfo!.toJson();
    }
    return res;
  }
}

class Doctor {
  String ownerId;

  String name;

  String description;

  String avatarInfo;
  Location location;
  Location? locationInfo;
  String locationDetails;

  Doctor(
      {required this.ownerId,
      required this.name,
      required this.description,
      required this.avatarInfo,
      required this.locationDetails,
      required this.location,
      this.locationInfo});

  Map<String, dynamic> toJson() {
    Map<String, dynamic> res = {
      'ownerId': ownerId,
      'name': name,
      'description': description,
      'avatarInfo': avatarInfo,
      'locationDetails': locationDetails,
      'location': location.toJson(),
    };
    if (locationInfo != null) {
      res["locationInfo"] = locationInfo!.toJson();
    }
    return res;
  }
}
