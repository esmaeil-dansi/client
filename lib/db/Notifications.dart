import 'package:dog_datting_client/db/NotificationType.dart';

import 'package:dog_datting_client/utils/constance.dart';
import 'package:hive/hive.dart';

part 'Notifications.g.dart';

@HiveType(typeId: NOTIFICATION_DB_ID)
class Notifications {
  @HiveField(4)
  int id;
  @HiveField(0)
  int postId;

  @HiveField(1)
  int placeId;

  @HiveField(3)
  NotificationType type;

  @HiveField(5)
  int time;
  @HiveField(6)
  bool isSeen;

  @HiveField(7)
  int animalId;

  Notifications(
      {required this.id,
      required this.postId,
      required this.placeId,
      this.isSeen = false,
      required this.animalId,
      required this.time,
      required this.type});

  static Notifications? fromJsom(dynamic data) {
    try {
      return Notifications(
        id: data["id"],
        postId: data["postId"] as int,
        animalId: data["animalId"] != null ? data["animalId"] as int : 0,
        isSeen: data["seen"] as bool,
        time: DateTime.now().millisecondsSinceEpoch,
        placeId: data["placeId"] ?? "",
        type: data["type"] == "LOST_ANIMAL"
            ? NotificationType.LOST_ANIMAL
            : NotificationType.values
                .firstWhere((element) => element.name == data["type"]),
      );
    } catch (e) {
      return null;
    }
  }
}
