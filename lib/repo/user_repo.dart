import 'package:dog_datting_client/dao/AdminRequestDao.dart';
import 'package:dog_datting_client/dao/AnimalDao.dart';
import 'package:dog_datting_client/dao/UserDao.dart';
import 'package:dog_datting_client/db/AdminRequest.dart';
import 'package:dog_datting_client/db/Animal.dart';
import 'package:dog_datting_client/db/Gallery.dart';
import 'package:dog_datting_client/db/Interests.dart';
import 'package:dog_datting_client/db/Notifications.dart';
import 'package:dog_datting_client/db/User.dart';
import 'package:dog_datting_client/repo/account_repo.dart';
import 'package:dog_datting_client/repo/file_repo.dart';
import 'package:dog_datting_client/services/user_service.dart';
import 'package:get_it/get_it.dart';
import 'package:logger/logger.dart';
import 'package:shared_preferences/shared_preferences.dart';

class UserRepo {
  final Map<String, String> _names = {};
  final _userDao = GetIt.I.get<UserDao>();
  final _userService = GetIt.I.get<UserService>();
  final _accountRepo = GetIt.I.get<AccountRepo>();
  final _fileRepo = GetIt.I.get<FileRepo>();
  final _animalDao = GetIt.I.get<AnimalDao>();
  final _adminReqDao = GetIt.I.get<AdminRequestDao>();

  final _logger = Logger();

  UserRepo() {
    SharedPreferences.getInstance().then((_) => _sharedPreferences = _);
  }

  late SharedPreferences _sharedPreferences;



  Future<void> fetchCurrentUsrInfo() async {
    try {
      var s = await _userService.getUser(_accountRepo.currentUserId);
      if (s != null) {
        List<String> blocked  = s.blocked ?? [];
        _sharedPreferences.setStringList("block", blocked);
        _userDao.save(s);
      }
    } catch (e) {
      _logger.e(e);
    }
  }

  Future<void> updateCertified(User user) async {
    if (await _userService.updateCertified(user)) {
      _userDao.save(user);
    }
  }

  Future<void> updateCasually(User user) async {
    if (await _userService.updateCasually(user)) {
      _userDao.save(user);
    }
  }

  Future<void> updateLook(User user) async {
    if (await _userService.updateLook(user)) {
      _userDao.save(user);
    }
  }

  Future<void> sendActivity() => _userService.sendActivity();

  Future<void> rejectRequest(AdminRequest adminRequest) async {
    try {
      if (await _userService.rejectRequest(
          adminRequest.id, _accountRepo.currentUserId)) {
        _adminReqDao.delete(adminRequest.id);
      }
    } catch (e) {
      _logger.e(e);
    }
  }

  Future<User?> getCurrentUser() => _userDao.get(_accountRepo.currentUserId);

  Future<void> submitRequest(AdminRequest adminRequest) async {
    try {
      if (await _userService.submitRequest(
          adminRequest.id, _accountRepo.currentUserId)) {
        _adminReqDao.delete(adminRequest.id);
      }
    } catch (e) {
      _logger.e(e);
    }
  }

  Future<void> fetchAdminRequest() async {
    for (var element
        in await _userService.fetchAdminRequest(_accountRepo.currentUserId)) {
      _adminReqDao.save(element);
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
      _logger.e(e);
    }
    return false;
  }

  Future<bool> editAnimal(Animal animal, bool chaneAvatar) async {
    try {
      if (chaneAvatar) {
        await _fileRepo.saveLocalFile(animal.avatarId);
      }
      _animalDao.save(animal);
      if (await _userService.editAnimal(animal, chaneAvatar)) {
        _animalDao.save(animal);
        return true;
      }
    } catch (e) {
      _logger.e(e);
    }
    return false;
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

  Future<bool> deleteAnimal(Animal animal) async {
    try {
      if (await _userService.deleteAnimal(animal)) {
        _animalDao.delete(animal);
        return true;
      }
    } catch (e) {
      _logger.e(e);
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

  Future<void> fetchUser(String userId) async {
    var user = await _userService.fetchUser(userId);
    if (user != null) {
      _userDao.save(user);
    }
  }

  void fetchProfile(String user) {
    fetchUser(user);
    fetchGallery(user);
    fetchAnimals(user);
    fetchFriends(user);
  }

  Future<void> fetchTopics() async {
    var res = await _userService.fetchTopics();
    if (res != null) {
      for (var element in res) {
        _userDao.saveInterests(Interests(name: element));
      }
    }
  }

  void fetchNotifications() async {
    await _userDao.deleteAllNotifications();
    var res = await _userService.getNotifications(_accountRepo.currentUserId);
    for (var element in res) {
      await _userDao.saveNotification(element);
    }
  }

  Future<void> seenNotification(Notifications notification) async {
    // if (await _userService.seenNotification(notification.id)) {
    //   _userDao.saveNotification(notification..isSeen = true);
    // }
  }

  Stream<List<Notifications>?> watchNotification() =>
      _userDao.watchNotifications();

  Future<void> manageFriends(
      List<String> addedFriends, List<String> removedFriends) async {
    try {
      addedFriends.forEach((element) async {
        try {
          if (await _userService.addFriend(
              _accountRepo.currentUserId, element)) {
            _userDao.save(User(userId: element, myFriend: true));
          }
        } catch (e) {
          _logger.e(e);
        }
      });

      removedFriends.forEach((element) async {
        try {
          if (await _userService.removeFriend(
              _accountRepo.currentUserId, element)) {
            _userDao.save(User(userId: element, myFriend: false));
          }
        } catch (e) {
          _logger.e(e);
        }
      });
    } catch (e) {
      _logger.e(e.toString());
    }
  }

  Future<void> createTopic(String topic) async {
    if (await _userService.createTopic(topic)) {
      _userDao.saveInterests(Interests(name: topic));
    }
  }

  Future<void> saveInterests(String s) async {
    _userDao.saveInterests(Interests(name: s));
  }

  Stream<List<Gallery>?> watchGallery(String uid) => _userDao.watchGallery(uid);

  Stream<User?> watchUser(String userId) => _userDao.watchUser(userId);

  Future<List<User>?> getAll() => _userDao.getAll();

  Stream<List<User>?> watchAll() => _userDao.watchAllUser();

  Stream<List<Interests>?> watchAllInterests() => _userDao.watchInterests();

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

  void deleteNotif(Notifications notify) async {
    if (await _userService.deleteNotif(notify.id)) {
      _userDao.removeNotification(notify.id);
    }
  }

  Future<Animal?> getAnimalById(int animalId) async {
    try {
      final a = await _animalDao.getAllById(animalId);
      if (a != null) {
        return a;
      } else {
        var animal = await _userService.getAnimalById(animalId);
        if (animal != null) {
          _animalDao.save(animal);
          return animal;
        }
      }
    } catch (e) {
      _logger.e(e.toString());
    }
  }
}
