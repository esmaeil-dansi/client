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
    Map<String, dynamic> p = {
      'ownerId': ownerId,
      'title': title,
      'description': description,
      'type': type.name,
      'fileUuid': fileUuid,
      'topics': topics,
      'location': location.toJson(),
    };
    if (locationInfo != null) {
      p["locationInfo"] = locationInfo!.toJson();
    }
    return p;
  }
}
