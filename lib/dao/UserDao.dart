import 'package:dog_datting_client/db/Gallery.dart';
import 'package:dog_datting_client/db/Interests.dart';
import 'package:dog_datting_client/db/Notifications.dart';
import 'package:hive/hive.dart';

import '../db/User.dart';

class UserDao {
  String _key() => "users";

  String _gKey(String uid) => "users-$uid";

  String _inKey() => "interests";

  String _notificationKey() => "_notificationKey";

  Future<Box<User>> _open() async {
    try {
      return Hive.openBox<User>(_key());
    } catch (e) {
      await Hive.deleteBoxFromDisk(_key());
      return Hive.openBox<User>(_key());
    }
  }

  Future<Box<Notifications>> _openNotifications() async {
    try {
      return Hive.openBox<Notifications>(_notificationKey());
    } catch (e) {
      await Hive.deleteBoxFromDisk(_notificationKey());
      return Hive.openBox<Notifications>(_notificationKey());
    }
  }

  Future<void> saveNotification(Notifications notification) async {
    var box = await _openNotifications();
    box.put(notification.id, notification);
  }

  Future<void> removeNotification(int id) async {
    var box = await _openNotifications();
    await box.delete(id);
  }

  Future<void> deleteAllNotifications() async {
    var box = await _openNotifications();
    await box.clear();
  }

  Stream<List<Notifications>?> watchNotifications() async* {
    var box = await _openNotifications();

    yield box.values.toList();

    yield* box.watch().map((event) => box.values.toList());
  }

  Future<Box<Interests>> _openInterests() async {
    try {
      return Hive.openBox<Interests>(_inKey());
    } catch (e) {
      await Hive.deleteBoxFromDisk(_inKey());
      return Hive.openBox<Interests>(_inKey());
    }
  }

  Stream<User?> watchUser(String usrId) async* {
    var box = await _open();
    yield box.get(usrId);

    yield* box.watch(key: usrId).map((event) => box.get(usrId));
  }

  Future<void> save(User user) async {
    var box = await _open();
    var u = box.get(user.userId);
    if (u != null) {
      u = u.copy(
          uid: user.userId,
          name: user.name,
          casually: user.casually,
          certified: user.certified,
          mate: user.mate,
          walk: user.walk,
          playingPartner: user.playingPartner,
          info: user.info,
          interests: user.interests,
          lastUpdateTime: user.lastUpdateTime,
          myFriend: user.myFriend);
      box.put(u.userId, u);
    } else {
      box.put(user.userId, user);
    }
  }

  Future<List<User>?> getFriends() async {
    var box = await _open();
    return box.values.where((element) => element.myFriend == true).toList();
  }

  Stream<List<User>?> watchFriends() async* {
    var box = await _open();
    yield box.values.where((element) => element.myFriend == true).toList();

    yield* box.watch().map((event) =>
        box.values.where((element) => element.myFriend == true).toList());
  }

  Future<List<User>?> getAll() async {
    var box = await _open();
    return box.values.toList();
  }

  Stream<List<User>?> watchAllUser() async* {
    var box = await _open();
    yield box.values.toList();

    yield* box.watch().map((e) => box.values.toList());
  }

  Future<User?> get(String userId) async {
    var box = await _open();
    return box.get(userId);
  }

  Future<void> saveInterests(Interests interests) async {
    var box = await _openInterests();
    box.put(interests.name, interests);
  }

  Stream<List<Interests>?> watchInterests() async* {
    var box = await _openInterests();
    yield box.values.toList();

    yield* box.watch().map((event) => box.values.toList());
  }

  Future<List<Gallery>?> getGallery(String uid) async {
    var box = await _openGallery(uid);
    return box.values.toList();
  }

  Future<void> deleteGallery(Gallery gallery) async {
    var box = await _openGallery(gallery.ownerId);
    box.delete(gallery.id);
  }

  Future<void> saveGallery(Gallery gallery) async {
    var box = await _openGallery(gallery.ownerId);
    await box.delete(gallery.time.toString());
    box.put(gallery.id > 0 ? gallery.id : gallery.time.toString(), gallery);
  }

  Stream<List<Gallery>?> watchGallery(String uid) async* {
    var box = await _openGallery(uid);
    yield box.values.toList();
    yield* box.watch().map((event) => box.values.toList());
  }

  Future<Box<Gallery>> _openGallery(String uid) async {
    try {
      return Hive.openBox<Gallery>(_gKey(uid));
    } catch (e) {
      await Hive.deleteBoxFromDisk(_gKey(uid));
      return Hive.openBox<Gallery>(_gKey(uid));
    }
  }
}
