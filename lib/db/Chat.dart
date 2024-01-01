import 'package:dog_datting_client/utils/constance.dart';
import 'package:hive/hive.dart';

part 'Chat.g.dart';

@HiveType(typeId: CHAT_DB_ID)
class Chat {
  @HiveField(0)
  String chatId;
  @HiveField(1)
  String lastMessage;
  @HiveField(2)
  String name;

  @HiveField(4)
  int lastMessageId;

  @HiveField(3)
  int lastTime;

  Chat(
      {required this.chatId,
      this.lastMessageId = 0,
      required this.lastMessage,
      required this.name,
      required this.lastTime});
}
