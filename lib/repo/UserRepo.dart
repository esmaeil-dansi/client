import 'package:dog_datting_client/dao/UserDao.dart';
import 'package:dog_datting_client/db/Gallery.dart';
import 'package:dog_datting_client/db/Interests.dart';
import 'package:dog_datting_client/db/Notifications.dart';
import 'package:dog_datting_client/db/User.dart';
import 'package:dog_datting_client/repo/AccountRepo.dart';
import 'package:dog_datting_client/services/userService.dart';
import 'package:get_it/get_it.dart';

class UserRepo {
  final Map<String, String> _names = {};
  final _userDao = GetIt.I.get<UserDao>();
  final _userService = GetIt.I.get<UserService>();
  final _accountRepo = GetIt.I.get<AccountRepo>();

  Future<void> saveUser(User user) => _userDao.save(user);

  Future<void> updateMyGallery(String path, {String comment = ""}) async {
    Gallery gallery = Gallery(
        ownerId: _accountRepo.currentUserId,
        fileInfo: path,
        comment: comment,
        time: DateTime.now().millisecondsSinceEpoch);
    _userDao.updateGallery(gallery);

    //todo
  }

  Stream<List<Notifications>?> watchNotification() =>
      _userDao.watchNotifications();

  Future<void> fetchNotifications() async {
    //todo
  }

  Future<void> createNotification(Notifications notifications) async {
    try {
      _userDao.saveNotification(notifications);
      //todo
    } catch (e) {
      print(e.toString());
    }
  }

  Future<void> saveInterests(String s) async {
    _userDao.saveInterests(Interests(name: s));
    //todo
  }

  Future<List<Interests>?> getAllInterests() => _userDao.getAllInterests();

  Stream<List<Gallery>?> watchGallery(String uid) => _userDao.watchGallery(uid);

  Stream<User?> watchUser(String userId) => _userDao.watchUser(userId);

  Future<List<User>?> getAll() => _userDao.getAll();

  Stream<List<User>?> watchFriends() => _userDao.watchFriends();

  Future<String?> getName(String userId) async {
    if (_names[userId] != null) {
      return _names[userId];
    } else {
      if (userId == _accountRepo.currentUserId) {
        _names[userId] = await _accountRepo.getUsername();
      } else {
        User? user = await _userDao.get(userId);
        if (user != null && (user.name?.isNotEmpty ?? false)) {
          _names[userId] = user.name!;
        } else {
          String? name = await _userService.getUserName(userId);
          if (name != null) _names[userId] = name;
        }
      }
      return _names[userId];
    }
  }

  void updateMyInfo(String text) async {
    User? user = await _userDao.get(_accountRepo.currentUserId);
    _userDao.save(user!..info = text);
    //todo
  }
}
