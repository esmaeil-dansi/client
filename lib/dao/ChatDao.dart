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

  Future<Chat?> getChat(String chatId) async {
    var box = await _open();
    return box.get(chatId);
  }

  Stream<List<Chat>> watch() async* {
    var box = await _open();

    yield sorted(box.values.toList());

    yield* box.watch().map((event) => sorted(box.values.toList()));
  }

  List<Chat> sorted(List<Chat> chats) {
    chats.sort((a, b) => b.lastTime - a.lastTime);
    return chats;
  }

  String _key() => "chats";
}
