import 'package:dog_datting_client/utils/constance.dart';
import 'package:hive/hive.dart';

part 'NotificationType.g.dart';

@HiveType(typeId: NOTIFICATION_TYPE_DB_ID)
enum NotificationType {
  @HiveField(0)
  NEWS,
  @HiveField(1)
  WARNING,
  @HiveField(2)
  LOSE,
  @HiveField(3)
  LOST_ANIMAL
}
