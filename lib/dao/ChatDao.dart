import 'package:dog_datting_client/db/Chat.dart';
import 'package:hive/hive.dart';

class ChatDao {
  Future<List<Chat>> getAll() async {
    Box<Chat> box = await _open();
    return box.values.toList();
  }

  Future<Box<Chat>> _open() async {
    try {
      return Hive.openBox<Chat>(_key());
    } catch (e) {
      await Hive.deleteBoxFromDisk(_key());
      return Hive.openBox<Chat>(_key());
    }
  }

  Future<void> saveChat(Chat chat) async {
    var box = await _open();
    box.put(chat.chatId, chat);
  }

  Stream<List<Chat>> watch() async* {
    var box = await _open();

    yield box.values.toList();

    yield* box.watch().map((event) => box.values.toList());
  }

  String _key() => "chats";
}
