import 'package:dog_datting_client/dao/AnimalDao.dart';
import 'package:dog_datting_client/dao/StoryDao.dart';
import 'package:dog_datting_client/db/Animal.dart';
import 'package:dog_datting_client/db/AnimalSex.dart';
import 'package:dog_datting_client/db/AnimalType.dart';
import 'package:dog_datting_client/db/Gallery.dart';
import 'package:dog_datting_client/db/Location.dart';
import 'package:dog_datting_client/db/NotificationType.dart';
import 'package:dog_datting_client/db/Notifications.dart';
import 'package:dog_datting_client/db/Story.dart';
import 'package:dog_datting_client/db/User.dart';
import 'package:dog_datting_client/models/Location.dart' as m;
import 'package:dog_datting_client/repo/AccountRepo.dart';
import 'package:dog_datting_client/services/HttpService.dart';
import 'package:dog_datting_client/services/fileService.dart';
import 'package:flutter/foundation.dart';
import 'package:get_it/get_it.dart';

class UserService {
  final _httpService = GetIt.I.get<HttpService>();

  final _storyDao = GetIt.I.get<StoryDao>();

  final _animalDao = GetIt.I.get<AnimalDao>();

  final _fileService = GetIt.I.get<FileService>();

  Map<String, m.Location> userLocations = {};

  Future<m.Location?> getLocation(String userId) async {
    try {
      if (userLocations[userId] != null) {
        return userLocations[userId];
      } else {
        var res = await _httpService.get("/getLocation/$userId");
        if (res.statusCode == 200) {
          m.Location location = m.Location(
              latitude: res.data["latitude"] as double,
              longitude: res.data["longitude"] as double);
          userLocations[userId] = location;
          return location;
        }
      }
    } catch (e) {
      return null;
    }
    return null;
  }

  Future<String?> getUserName(String userId) async {
    try {
      var res = await _httpService.get("/getUsername/$userId");
      if (res.statusCode == 200) {
        return res.data;
      }
    } catch (e) {
      return null;
    }
  }

  Future<User?> fetchUserInfo(String userId) async {
    try {
      var res = await _httpService.get("/fetchUserInfo/$userId");
      //todo
    } catch (e) {}
  }

  Future<List<Animal>?> fetchAnimals(String owner) async {
    try {
      var res = await _httpService.get("/getAnimals");
      List<Animal> result = [];
      if (res.statusCode == 200) {
        for (var a in (res.data as List<dynamic>)) {
          result.add(
            Animal(
                name: a["name"],
                type: AnimalType.values.firstWhere(
                    (element) => element.name == a["type"] as String),
                birthDay: a["birthDay"],
                breed: a["breed"],
                passed: a["passed"] as bool,
                avatarId: a["avatarId"],
                neutered: a["neutered"] as bool,
                death: a["death"],
                sex: AnimalSex.values
                    .firstWhere((element) => element == a["sex"]),
                description: a["description"]),
          );
        }
      }
    } catch (e) {
      print(e);
    }
  }

  Future<Animal?> editAnimal(Animal animal) async {
    try {
      await _httpService.post("/editAnimal", animal.toJson());
      return animal;
    } catch (e) {
      print(e);
    }
    return null;
  }

  Future<void> addNewAnimal(Animal animal) async {
    try {
      animal.owner = GetIt.I.get<AccountRepo>().currentUserId;
      _animalDao.save(animal);
      if (animal.avatarId.isNotEmpty) {
        var avatar = await _fileService.uploadMessageFile(animal.avatarId);
        if (avatar != null) {
          //todo
          // animal.avatarId = avatar;
          var res = await _httpService.post("/addNewAnimal", animal.toJson());
          animal.id = res.data["id"] as int;
          // _animalDao.save(animal);
        }
      }
    } catch (e) {
      print(e);
    }
  }

  Future<bool> addNewFriend(String userId) async {
    try {
      var res = await _httpService.post("/addNewFriend", userId);
      return res.statusCode == 200;
    } catch (e) {
      print(e.toString());
    }
    return false;
  }

  fetchMyFriends() async {
    var res = await _httpService
        .get("/fetchFriends/${GetIt.I.get<AccountRepo>().currentUserId}");
    if (res.statusCode == 200) {
      //todo
    }
  }

  Future<Story?> getStory(String userId) async {
    var s = await _storyDao.getStory(userId);
    if (s != null) {
      return s;
    } else {
      var res = await _httpService.get("/fetchStory/$userId");
      if (res.statusCode == 200) {
        Story story = Story(
            userId: userId,
            fileInfo: res.data["fileInfo"],
            time: res.data["time"] as int,
            description: res.data["description"]);
        _storyDao.save(story);
        return story;
      }
    }
    return null;
  }

  Future<List<User>?> getAllUser() async {
    try {
      var res = await _httpService.get("/getAllUser");
      if (res.statusCode == 200) {
        List<User> result = [];
        for (var u in (res.data as List<dynamic>)) {
          result.add(User(
              userId: u["uuid"],
              name: u["firstname"],
              info: u["info"],
              interests: (u["interests"] as String).split(",")));
        }
        return result;
      }
    } catch (e) {
      print(e);
    }
    return null;
  }

  Future<void> createNotification(
      Notifications notifications, String sender) async {
    try {
      var res = await _httpService.post(
          "/createNotification/$sender", notifications.toJson());
    } catch (e) {
      if (kDebugMode) {
        print(e);
      }
    }
  }

  Future<List<Notifications>?> getNotifications(String user) async {
    try {
      var res = await _httpService.get("/getAllNotifications/$user");
      if (res.statusCode == 200) {
        List<Notifications> result = [];
        for (var n in (res.data as List<dynamic>)) {
          result.add(Notifications(
              senderId: n["sender"],
              time: n["time"] as int,
              fileId: n["fileInfo"],
              location: n["location"] != null
                  ? Location(
                      lon: n["location"]["lon"] as double,
                      lat: n["location"]["lat"] as double)
                  : null,
              type: NotificationType.values
                  .firstWhere((element) => element.name == n["type"]),
              body: n["body"]));
        }
      }
    } catch (e) {
      print(e);
    }
    return null;
  }

  Future<List<String>?> getFriend(String user) async {
    try {
      var r = await _httpService.get("/getFriends/$user");
      if (r.statusCode == 200) {
        return (r.data as List<dynamic>).map((e) => e.toString()).toList();
      }
    } catch (e) {
      print(e);
    }
    return null;
  }

  Future<Gallery?> updateGallery(Gallery gallery) async {
    try {
      var fileInfo = await _fileService.uploadMessageFile(gallery.fileInfo);
      if (fileInfo != null) {
        gallery.fileInfo = fileInfo;
        var res = await _httpService.post(
            "/updateGallery/${gallery.ownerId}", gallery.toJson());
        if (res.statusCode == 200) {
          gallery.id = res.data as int;
          return gallery;
        }
      }
    } catch (e) {
      print(e.toString());
    }
    return null;
  }

  Future<User?> getUser(String user) async {
    try {
      var res = await _httpService.get("/getUser");
      if (res.statusCode == 200) {
        return User(
            userId: user,
            name: res.data["firstname"],
            myFriend: true,
            interests: (res.data["interests"] as String).split(",").toList(),
            info: res.data["info"]);
      }
    } catch (e) {
      print(e);
    }
    return null;
  }

  Future<List<Gallery>?> fetchGallery(String user) async {
    try {
      var res = await _httpService.get("getGallery/$user");
      if (res.statusCode == 200) {
        List<Gallery> result = [];
        for (var g in res.data as List<dynamic>) {
          result.add(Gallery(
              id: g["id"] as int,
              ownerId: g["user"],
              fileInfo: g["fileInfo"],
              time: g["time"] as int,
              comment: g["comment"]));
        }
        return result;
      }
    } catch (e) {
      print(e);
    }
    return null;
  }

  Future<bool> addFriend(String owner, String user) async {
    try {
      var res = await _httpService.post("/addFriend/$owner/$user", "");
      if (res.statusCode == 200) {
        return true;
      }
    } catch (e) {
      print(e);
    }
    return false;
  }

  Future<bool> saveStory(Story story) async {
    try {
      var fileInfo = await _fileService.uploadMessageFile(story.fileInfo);
      if (fileInfo != null) {
        story.fileInfo = fileInfo;
        var res = await _httpService.post("/saveStory", story.toJson());
        if (res.statusCode == 200) {
          return true;
        }
      }
    } catch (e) {
      print(e.toString());
    }
    return false;
  }
}
