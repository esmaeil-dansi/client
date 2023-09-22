import 'package:dog_datting_client/db/Location.dart';
import 'package:dog_datting_client/db/NotificationType.dart';

import 'package:dog_datting_client/repo/Constance.dart';
import 'package:hive/hive.dart';

part 'Notifications.g.dart';

@HiveType(typeId: NOTIFICATION_DB_ID)
class Notifications {
  @HiveField(0)
  String senderId;

  @HiveField(1)
  String body;

  @HiveField(2)
  String fileId;

  @HiveField(8)
  Location? location;

  @HiveField(3)
  int notificationId;

  @HiveField(4)
  NotificationType type;

  @HiveField(5)
  int time;

  @HiveField(6)
  bool isSeen;

  @HiveField(7)
  String packetId;

  Notifications(
      {required this.senderId,
      required this.time,
      required this.fileId,
      required this.type,
      required this.body,
      required this.packetId,
      this.notificationId = 0,
      this.location,
      this.isSeen = false});

  Map<String, dynamic> toJson() => {
        "type": type.name,
        "location": location?.toJson(),
        "body": body,
        "fileInfo": fileId,
        "packetId": packetId
      };

  static Notifications? fromJsom(dynamic data) {
    try {
      return Notifications(
          senderId: data["sender"],
          time: data["time"] as int,
          packetId: data["packetId"] ?? "",
          fileId: data["fileInfo"],
          type: NotificationType.values
              .firstWhere((element) => element.name == data["type"]),
          location: data["location"] != null
              ? Location.fromJson(data["location"])
              : null,
          notificationId: data["id"] as int,
          body: data["body"]);
    } catch (e) {
      return null;
    }
  }
}
