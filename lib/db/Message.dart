import 'package:dog_datting_client/db/MessageType.dart';
import 'package:dog_datting_client/utils/constance.dart';
import 'package:hive/hive.dart';

part 'Message.g.dart';

@HiveType(typeId: MESSAGE_DB_ID)
class Message {
  @HiveField(0)
  int id;

  @HiveField(1)
  String packetId;

  @HiveField(2)
  String from;

  @HiveField(3)
  String to;

  @HiveField(4)
  String body;

  @HiveField(5)
  String chatId;

  @HiveField(6)
  MessageType type;

  @HiveField(7)
  bool isSeen;

  @HiveField(9)
  int time;

  Message(
      {this.id = 0,
      required this.packetId,
      required this.from,
      required this.to,
      required this.body,
      required this.chatId,
      required this.time,
      this.isSeen = false,
      required this.type});
}
