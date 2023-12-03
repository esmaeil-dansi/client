import 'dart:convert';
import 'dart:ui';

import 'package:dog_datting_client/dao/StoryDao.dart';
import 'package:dog_datting_client/db/AdminRequest.dart';
import 'package:dog_datting_client/db/Advertising.dart';
import 'package:dog_datting_client/db/Animal.dart';
import 'package:dog_datting_client/db/AnimalSex.dart';
import 'package:dog_datting_client/db/AnimalType.dart';
import 'package:dog_datting_client/db/Gallery.dart';
import 'package:dog_datting_client/db/Notifications.dart';
import 'package:dog_datting_client/db/Story.dart';
import 'package:dog_datting_client/db/User.dart';
import 'package:dog_datting_client/models/Heath.dart';
import 'package:dog_datting_client/models/Location.dart' as m;
import 'package:dog_datting_client/repo/account_repo.dart';
import 'package:dog_datting_client/repo/file_repo.dart';
import 'package:dog_datting_client/services/HttpService.dart';
import 'package:flutter/foundation.dart';
import 'package:get_it/get_it.dart';

class UserService {
  final _httpService = GetIt.I.get<HttpService>();

  final _storyDao = GetIt.I.get<StoryDao>();

  final _fileRepo = GetIt.I.get<FileRepo>();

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

  Future<List<Advertising>> fetchAdvertising() async {
    var result = <Advertising>[];
    try {
      var res = await _httpService.get("/fetchAdvertising");
      if (res.statusCode == 200) {
        for (var a in (res.data as List<dynamic>)) {
          result.add(Advertising.fromJson(a));
        }
      }
    } catch (e) {
      print(e);
    }
    return result;
  }

  Future<List<AdminRequest>> fetchAdminRequest(String requester) async {
    var result = <AdminRequest>[];
    try {
      var res = await _httpService.get("/fetchRequests/$requester");
      if (res.statusCode == 200) {
        for (var a in (res.data as List<dynamic>)) {
          result.add(AdminRequest.fromJson(a));
        }
      }
    } catch (e) {
      print(e);
    }
    return result;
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
      var res = await _httpService.get("/getAnimals/$owner");
      List<Animal> result = [];
      if (res.statusCode == 200) {
        for (var a in (res.data as List<dynamic>)) {
          result.add(Animal.fromJson(a, owner));
        }
        return result;
      }
    } catch (e) {
      print(e);
    }
  }

  Future<bool> editAnimal(Animal animal) async {
    try {
      await _httpService.post("/editAnimal", animal.toJson());
      return true;
    } catch (e) {
      print(e);
    }
    return false;
  }

  Future<List<HeathRes>?> fetchHeath(String animalUid) async {
    try {
      var res = await _httpService.get("/getHeath/$animalUid");
      if (res.statusCode == 200) {
        List<HeathRes> result = [];
        for (var n in (res.data as List<dynamic>)) {
          var heath = Heath.fromJson(jsonDecode(n["body"]));
          result.add(HeathRes(
              heath,
              (n["fileUuids"] as List<dynamic>)
                  .map((e) => e.toString())
                  .toList()));
        }
        return result;
      }
    } catch (e) {
      if (kDebugMode) {
        print(e);
      }
    }
    return null;
  }

  Future<bool> submitRequest(int requestId, String uerId) async {
    try {
      return (await _httpService.post("/submitRequest/$requestId/$uerId", ''))
              .statusCode ==
          200;
    } catch (e) {
      print(e);
    }
    return false;
  }

  Future<bool> rejectRequest(int requestId, String uerId) async {
    try {
      return (await _httpService.post("/rejectRequest/$requestId/$uerId", ''))
              .statusCode ==
          200;
    } catch (e) {
      print(e);
    }
    return false;
  }

  Future<bool> addHeath(Heath heath, String animalUid, String fileUuid) async {
    try {
      var res = await _httpService.post("/addHeath/$animalUid",
          {'body': jsonEncode(heath.toJson()), 'fileUuid': fileUuid});
      return res.statusCode == 200;
    } catch (e) {
      print(e);
    }
    return false;
  }

  Future<bool> deleteGallery(Gallery gallery) async {
    try {
      await _httpService.get("/deleteGallery/${gallery.ownerId}/${gallery.id}");
      return true;
    } catch (e) {
      print(e);
    }
    return false;
  }

  Future<bool> deleteAnimal(Animal animal) async {
    try {
      await _httpService.get("/deleteAnimal/${animal.owner}/${animal.id}");
      return true;
    } catch (e) {
      print(e);
    }
    return false;
  }

  Future<Animal?> addNewAnimal(Animal animal) async {
    try {
      if (animal.avatarId.isNotEmpty) {
        var avatar = await _fileRepo.uploadFile(animal.avatarId);
        if (avatar != null) {
          animal.avatarId = avatar;
          var res = await _httpService.post("/addNewAnimal", animal.toJson());
          animal.id = res.data as int;
          return animal;
        }
      }
    } catch (e) {
      print(e);
    }
    return null;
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
          if (u["uuid"] != null && u["uuid"].toString().isNotEmpty) {
            result.add(User(
                userId: u["uuid"] ?? "",
                name: u["firstname"] ?? "",
                info: u["info"] ?? "",
                interests: (u["interests"] ?? "").split(",")));
          }
        }
        return result;
      }
    } catch (e) {
      print(e);
    }

    return null;
  }

  Future<bool> updateMyInfo(User user) async {
    try {
      await _httpService.post("/editInfo/${user.userId}", user.info ?? "");
      return true;
    } catch (e) {
      print(e);
    }
    return false;
  }

  Future<void> createAdvertisement(
      Advertising advertising, String sender) async {
    try {
      if (advertising.fileUuid.isNotEmpty) {
        var res = await _fileRepo.uploadFile(advertising.fileUuid);
        advertising.fileUuid = res!;
      }
      await _httpService.post(
          "/createAdvertising/$sender", advertising.toJson());
    } catch (e) {
      if (kDebugMode) {
        print(e);
      }
    }
  }

  Future<void> createNotification(
      Notifications notifications, String sender) async {
    try {
      if (notifications.fileId.isNotEmpty) {
        var res = await _fileRepo.uploadFile(notifications.fileId);
        notifications.fileId = res!;
      }
      await _httpService.post(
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
          result.add(Notifications.fromJsom(n)!);
        }
        return result;
      }
    } catch (e) {
      print(e);
    }
    return null;
  }

  Future<List<User>?> getFriend(String user) async {
    try {
      var r = await _httpService.get("/getFriends/$user");
      if (r.statusCode == 200) {
        return (r.data as List<dynamic>)
            .map((e) => User(
                  userId: e["uuid"],
                  name: e["firstname"],
                  info: e["info"],
                  username: e["username"] ?? e["firstname"],
                ))
            .toList();
      }
    } catch (e) {
      print(e);
    }
    return null;
  }

  Future<Gallery?> updateGallery(Gallery gallery) async {
    try {
      var fileInfo = await _fileRepo.uploadFile(gallery.fileInfo);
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
      var res = await _httpService.get("/getUser/$user");
      if (res.statusCode == 200) {
        return User(
            userId: user,
            name: res.data["firstname"],
            myFriend: true,
            username: res.data["username"] ?? res.data["firstname"],
            interests: res.data["interests"] != null
                ? (res.data["interests"] as String).split(",").toList()
                : null,
            info: res.data["info"]);
      }
    } catch (e) {
      print(e);
    }
    return null;
  }

  Future<List<Gallery>?> fetchGallery(String user) async {
    try {
      var res = await _httpService.get("/getGallery/$user");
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

  Future<List<String>?> fetchTopics() async {
    try {
      var res = await _httpService.get("/getAllTopics");

      List<String> result = [];
      for (var g in res.data as List<dynamic>) {
        result.add(g["name"]);
      }
      return result;
    } catch (e) {
      print(e);
    }
    return null;
  }

  Future<bool> editInterests(User user) async {
    try {
      await _httpService.post(
          "/editInterests/${user.userId}",
          user.interests != null && user.interests!.isNotEmpty
              ? user.interests!.join(",")
              : ",");
      return true;
    } catch (e) {
      print(e);
    }
    return false;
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

  Future<bool> removeFriend(String owner, String user) async {
    try {
      return (await _httpService.post("/removeFriend/$owner/$user", ""))
              .statusCode ==
          200;
    } catch (e) {
      print(e);
    }
    return false;
  }

  Future<bool> saveStory(Story story) async {
    // try {
    //   var fileInfo = await _fileService.uploadMessageFile(story.fileInfo);
    //   if (fileInfo != null) {
    //     story.fileInfo = fileInfo;
    //     var res = await _httpService.post("/saveStory", story.toJson());
    //     if (res.statusCode == 200) {
    //       return true;
    //     }
    //   }
    // } catch (e) {
    //   print(e.toString());
    // }
    return false;
  }

  Future<bool> createTopic(String topic) async {
    try {
      var res = await _httpService.post("/createTopic/$topic", "");
      return res.statusCode == 200;
      return true;
    } catch (e) {
      print(e);
    }
    return false;
  }
}
