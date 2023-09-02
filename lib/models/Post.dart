import 'package:dog_datting_client/db/PostType.dart';

class Post {
  String ownerId;

  String title;

  String description;

  PostType type;

  String fileUuid;

  Location location;

  Post(
      {required this.ownerId,
      required this.title,
      required this.location,
      required this.description,
      required this.type,
      required this.fileUuid});

  Map<String, dynamic> toJson() => {
        'ownerId': ownerId,
        'title': title,
        'description': description,
        'type': type.toString(),
        'fileUuid': fileUuid,
        'location': location.toJson()
      };
}

class Location {
  double lat;
  double lon;

  Location({required this.lat, required this.lon});

  Map<String, dynamic> toJson() => {'lat': lat, 'lon': lon};
}

class Doctor {
  String ownerId;

  String name;

  String description;

  String avatarInfo;
  Location location;

  Doctor(
      {required this.ownerId,
      required this.name,
      required this.description,
      required this.avatarInfo,
      required this.location});

  Map<String, dynamic> toJson() => {
        'ownerId': ownerId,
        'name': name,
        'description': description,
        'avatarInfo': avatarInfo,
        'location': location.toJson()
      };
}
