import 'package:hive/hive.dart';

import '../db/User.dart';

class UserDao {
  String _key() => "users";

  Future<Box<User>> _open() async {
    try {
      return Hive.openBox<User>(_key());
    } catch (e) {
      await Hive.deleteBoxFromDisk(_key());
      return Hive.openBox<User>(_key());
    }
  }

  Future<void> save(User user) async {
    var box = await _open();
    box.put(user.userId, user);
  }

  Future<User?> get(String userId) async {
    var box = await _open();
    box.get(userId);
  }
}
