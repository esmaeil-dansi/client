import 'package:dog_datting_client/db/Avatar.dart';
import 'package:hive/hive.dart';

class AvatarDao {
  Future<Avatar?> getAvatar(String userId) async {
    try {
      Box<Avatar> box = await _open();
      return box.values.toList().first;
    } catch (_) {
      return null;
    }
  }

  Future<Box<Avatar>> _open() async {
    try {
      return Hive.openBox<Avatar>(_key());
    } catch (e) {
      await Hive.deleteBoxFromDisk(_key());
      return Hive.openBox<Avatar>(_key());
    }
  }

  Future<void> save(Avatar avatar) async {
    var box = await _open();
    box.put(avatar.userId, avatar);
  }

  String _key() => "avatar";
}
