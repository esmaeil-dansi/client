import 'package:dog_datting_client/utils/constance.dart';
import 'package:hive/hive.dart';

part 'MessageType.g.dart';

@HiveType(typeId: MESSAGE_TYPE_ID)
enum MessageType {
  @HiveField(0)
  TEXT,
  @HiveField(1)
  IMAGE,
  @HiveField(2)
  LOCATION,
  @HiveField(3)
  VOICE,
}
