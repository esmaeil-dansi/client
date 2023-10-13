import 'package:dog_datting_client/dao/AnimalDao.dart';
import 'package:dog_datting_client/dao/UserDao.dart';
import 'package:dog_datting_client/db/Animal.dart';
import 'package:dog_datting_client/db/Gallery.dart';
import 'package:dog_datting_client/db/Interests.dart';
import 'package:dog_datting_client/db/Notifications.dart';
import 'package:dog_datting_client/db/User.dart';
import 'package:dog_datting_client/repo/AccountRepo.dart';
import 'package:dog_datting_client/repo/fileRepo.dart';
import 'package:dog_datting_client/services/userService.dart';
import 'package:get_it/get_it.dart';

class UserRepo {
  final Map<String, String> _names = {};
  final _userDao = GetIt.I.get<UserDao>();
  final _userService = GetIt.I.get<UserService>();
  final _accountRepo = GetIt.I.get<AccountRepo>();
  final _fileRepo = GetIt.I.get<FileRepo>();
  final _animalDao = GetIt.I.get<AnimalDao>();

  Future<void> fetchCurrentUsrInfo() async {
    try {
      var s = await _userService.getUser(_accountRepo.currentUserId);
      if (s != null) {
        _userDao.save(s);
      }
    } catch (e) {
      print(e);
    }
  }

  Future<void> saveUser(User user) => _userDao.save(user);

  Future<void> updateInterests(User user) async {
    if (await _userService.editInterests(user)) saveUser(user);
  }

  Future<void> getAllUser() async {
    var res = await _userService.getAllUser();
    if (res != null && res.isNotEmpty) {
      res.forEach((u) async {
        await _userDao.save(u);
      });
    }
  }

  Future<void> addGallery(
      {required String path,
      required String owner,
      String comment = ""}) async {
    Gallery gallery = Gallery(
        ownerId: owner,
        fileInfo: path,
        comment: comment,
        time: DateTime.now().millisecondsSinceEpoch);
    if (gallery.fileInfo.isNotEmpty) {
      _fileRepo.saveLocalFile(path);
    }
    _userDao.saveGallery(gallery);
    var g = await _userService.updateGallery(gallery);
    if (g != null) {
      _userDao.saveGallery(gallery);
    }
  }

  Future<bool> deleteGallery(Gallery gallery) async {
    try {
      if (await _userService.deleteGallery(gallery)) {
        await _userDao.deleteGallery(gallery);
        return true;
      }
    } catch (e) {
      print(e);
    }
    return false;
  }

  Future<bool> deleteAnimal(Animal animal) async {
    try {
      if (await _userService.deleteAnimal(animal)) {
        _animalDao.delete(animal);
        return true;
      }
    } catch (e) {
      print(e);
    }
    return false;
  }

  Future<void> fetchFriends(String user) async {
    var res = await _userService.getFriend(user);
    if (res != null) {
      for (var g in res) {
        if (g.userId != _accountRepo.currentUserId) {
          _userDao.save(g..myFriend = true);
        }
      }
    }
  }

  Future<void> fetchAnimals(String user) async {
    if (user == _accountRepo.currentUserId) {
      var r = await _animalDao.getAllByOwner(user);
      if (r.isNotEmpty) {
        return;
      }
    }
    var res = await _userService.fetchAnimals(user);
    if (res != null) {
      for (var g in res) {
        _animalDao.save(g);
      }
    }
  }

  Future<void> fetchGallery(String user) async {
    if (user == _accountRepo.currentUserId) {
      var r = await _userDao.getGallery(user);
      if (r == null || r.isNotEmpty) {
        return;
      }
    }

    var res = await _userService.fetchGallery(user);
    if (res != null) {
      for (var g in res) {
        _userDao.saveGallery(g);
      }
    }
  }

  void fetchProfile(String user) {
    fetchGallery(user);
    fetchAnimals(user);
    fetchFriends(user);
  }

  Future<void> addNewAnimal(Animal animal) async {
    if (animal.avatarId.isNotEmpty) {
      await _fileRepo.saveLocalFile(animal.avatarId);
    }
    animal.owner = _accountRepo.currentUserId;
    _animalDao.save(animal);
    var res = await _userService.addNewAnimal(animal);
    if (res != null) {
      _animalDao.save(animal);
    } else {
      _animalDao.delete(animal);
    }
  }

  void fetchNotifications() async {
    var res = await _userService.getNotifications(_accountRepo.currentUserId);
    if (res != null) {
      for (var element in res) {
        _userDao.saveNotification(element);
      }
    }
  }

  Stream<List<Notifications>?> watchNotification() =>
      _userDao.watchNotifications();

  Future<void> manageFriends(List<String> friends) async {
    try {
      friends.forEach((element) async {
        try {
          if (await _userService.addFriend(
              _accountRepo.currentUserId, element)) {
            _userDao.save(User(userId: element, myFriend: true));
          }
        } catch (e) {
          print(e);
        }
      });
    } catch (e) {
      print(e.toString());
    }
  }

  Future<void> createNotification(Notifications notifications) async {
    try {
      if (notifications.fileId.isNotEmpty) {
        _fileRepo.saveLocalFile(notifications.fileId);
      }
      _userDao.saveNotification(notifications);
      _userService.createNotification(
          notifications, _accountRepo.currentUserId);
    } catch (e) {
      print(e.toString());
    }
  }

  Future<void> createTopic() async {
    //todo
  }

  Future<void> saveInterests(String s) async {
    _userDao.saveInterests(Interests(name: s));
  }

  Future<List<Interests>?> getAllInterests() => _userDao.getAllInterests();

  Stream<List<Gallery>?> watchGallery(String uid) => _userDao.watchGallery(uid);

  Stream<User?> watchUser(String userId) => _userDao.watchUser(userId);

  Future<List<User>?> getAll() => _userDao.getAll();

  Stream<List<User>?> watchAll() => _userDao.watchAllUser();

  Stream<List<User>?> watchFriends() => _userDao.watchFriends();

  Future<List<User>?> getFriends() => _userDao.getFriends();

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
    user!.info = text;
    if (await _userService.updateMyInfo(user)) {
      _userDao.save(user);
    }
  }
}
