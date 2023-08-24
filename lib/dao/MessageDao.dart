import 'package:dog_datting_client/db/Message.dart';
import 'package:hive/hive.dart';

class MessageDao {
  Future<Box<Message>> _open(String chatId) async {
    try {
      return Hive.openBox<Message>(_key(chatId));
    } catch (e) {
      await Hive.deleteBoxFromDisk(_key(chatId));
      return Hive.openBox<Message>(_key(chatId));
    }
  }

  Future<Message?> getMessage(String packetId, String chatId) async {
    var b = await _open(chatId);
    return b.get(packetId);
  }

  Future<void> save(Message message) async {
    var box = await _open(message.chatId);
    box.put(message.packetId, message);
  }

  Stream<List<Message>> watch(String chatId) async* {
    var box = await _open(chatId);

    yield box.values.toList();

    yield* box.watch().map((event) => box.values.toList());
  }

  String _key(String chatId) => "messages-$chatId";
}
