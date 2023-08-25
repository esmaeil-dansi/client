import 'package:dog_datting_client/db/PostType.dart';

class Post {
  String ownerId;

  String title;

  String description;

  PostType type;

  String fileUuid;

  double lat;

  double lon;

  Post(
      {required this.ownerId,
      required this.title,
      required this.lat,
      required this.lon,
      required this.description,
      required this.type,
      required this.fileUuid});

  Map<String, dynamic> toJson() => {
        'ownerId': ownerId,
        'title': title,
        'description': description,
        'type': type.toString(),
        'fileUuid': fileUuid,
      };
}

class Doctor {
  String ownerId;

  String name;

  String description;

  String avatarInfo;

  Doctor(
      {required this.ownerId,
      required this.name,
      required this.description,
      required this.avatarInfo});

  Map<String, dynamic> toJson() => {
        'ownerId': ownerId,
        'name': name,
        'description': description,
        'avatarInfo': avatarInfo,
      };
}
