import 'dart:convert';

import 'package:dog_datting_client/dao/StoryDao.dart';
import 'package:dog_datting_client/db/AdminRequest.dart';
import 'package:dog_datting_client/db/Animal.dart';
import 'package:dog_datting_client/db/Gallery.dart';
import 'package:dog_datting_client/db/Notifications.dart';
import 'package:dog_datting_client/db/Story.dart';
import 'package:dog_datting_client/db/User.dart';
import 'package:dog_datting_client/models/Heath.dart';
import 'package:dog_datting_client/models/updateLookModel.dart';
import 'package:dog_datting_client/models/user_search_req.dart';
import 'package:dog_datting_client/models/user_search_res.dart';
import 'package:dog_datting_client/repo/account_repo.dart';
import 'package:dog_datting_client/repo/file_repo.dart';
import 'package:dog_datting_client/services/http_service.dart';
import 'package:flutter/foundation.dart';
import 'package:get_it/get_it.dart';
import 'package:logger/logger.dart';
import 'package:shared_preferences/shared_preferences.dart';

class UserService {
  final _httpService = GetIt.I.get<HttpService>();
  final _storyDao = GetIt.I.get<StoryDao>();
  final _fileRepo = GetIt.I.get<FileRepo>();
  final _accountRepo = GetIt.I.get<AccountRepo>();
  final _logger = Logger();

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
      _logger.e(e);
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
      _logger.e(e);
    }
    return null;
  }

  Future<List<Animal>> fetchAnimals(String owner) async {
    try {
      var res = await _httpService.get("/getAnimals/$owner");
      List<Animal> result = [];
      if (res.statusCode == 200) {
        for (var a in (res.data as List<dynamic>)) {
          result.add(Animal.fromJson(a));
        }
      }
      return result;
    } catch (e) {
      _logger.e(e);
      return [];
    }
  }

  Future<bool> editAnimal(Animal animal, bool chaneAvatar) async {
    try {
      String? avatarId = "";
      if (chaneAvatar) {
        avatarId = await _fileRepo.uploadFile(animal.avatarId);
      }
      if (!chaneAvatar || avatarId != null) {
        if (chaneAvatar && avatarId != null) {
          animal.avatarId = avatarId;
        }
        var res = await _httpService.post("/editAnimal", animal.toJson());
        return res.statusCode == 200;
      }
    } catch (e) {
      _logger.e(e);
    }
    return false;
  }

  Future<Animal?> addNewAnimal(Animal animal) async {
    try {
      String? avatarId = "";
      if (animal.avatarId.isNotEmpty) {
        avatarId = await _fileRepo.uploadFile(animal.avatarId);
      }
      if (avatarId != null) {
        animal.avatarId = avatarId;
        var res = await _httpService.post("/addNewAnimal", animal.toJson());
        animal.id = res.data as int;
        return animal;
      }
    } catch (e) {
      _logger.e(e);
    }
    return null;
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
                  .toList(),
              n["id"]));
        }
        return result;
      }
    } catch (e) {
      if (kDebugMode) {
        _logger.e(e);
      }
    }
    return null;
  }

  Future<bool> submitRequest(int requestId, String uerId) async {
    try {
      return (await _httpService.post("/submitRequest/$requestId", ''))
              .statusCode ==
          200;
    } catch (e) {
      _logger.e(e);
    }
    return false;
  }

  Future<bool> rejectRequest(int requestId, String uerId) async {
    try {
      return (await _httpService.post("/rejectRequest/$requestId", ''))
              .statusCode ==
          200;
    } catch (e) {
      _logger.e(e);
    }
    return false;
  }

  Future<int?> addHeath(Heath heath, String animalUid, String fileUuid) async {
    try {
      var res = await _httpService.post("/addHeath/$animalUid",
          {'body': jsonEncode(heath.toJson()), 'fileUuid': fileUuid});
      return res.data;
    } catch (e) {
      _logger.e(e);
    }
    return null;
  }

  Future<bool> deleteGallery(Gallery gallery) async {
    try {
      await _httpService.get("/deleteGallery/${gallery.ownerId}/${gallery.id}");
      return true;
    } catch (e) {
      _logger.e(e);
    }
    return false;
  }

  Future<bool> deleteAnimal(Animal animal) async {
    try {
      await _httpService.get("/deleteAnimal/${animal.owner}/${animal.id}");
      return true;
    } catch (e) {
      _logger.e(e);
    }
    return false;
  }

  Future<bool> addNewFriend(String userId) async {
    try {
      var res = await _httpService.post("/addNewFriend", userId);
      return res.statusCode == 200;
    } catch (e) {
      _logger.e(e);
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

  Future<User?> fetchUser(String userId) async {
    try {
      var res = await _httpService.get("/getUser/$userId");
      if (res.statusCode == 200) {
        return User.fromJson(res.data);
      }
    } catch (e) {
      _logger.e(e);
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
            result.add(User.fromJson(u));
          }
        }
        return result;
      }
    } catch (e) {
      _logger.e(e);
    }

    return null;
  }

  Future<bool> updateMyInfo(User user) async {
    try {
      await _httpService.post("/editInfo/${user.userId}", user.info ?? "");
      return true;
    } catch (e) {
      _logger.e(e);
    }
    return false;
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
      _logger.e(e);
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
      _logger.e(e);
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
            blocked: res.data["blocked"] != null
                ? (res.data["blocked"] as List<dynamic>)
                    .map((e) => e.toString())
                    .toList()
                : [],
            interests: res.data["interests"] != null
                ? (res.data["interests"] as String).split(",").toList()
                : null,
            info: res.data["info"]);
      }
    } catch (e) {
      _logger.e(e);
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
      _logger.e(e);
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
      _logger.e(e);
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
      _logger.e(e);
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
      _logger.e(e);
    }
    return false;
  }

  Future<bool> removeFriend(String owner, String user) async {
    try {
      return (await _httpService.post("/removeFriend/$owner/$user", ""))
              .statusCode ==
          200;
    } catch (e) {
      _logger.e(e);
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
    } catch (e) {
      _logger.e(e);
    }
    return false;
  }

  Future<List<Notifications>> getNotifications(String user) async {
    try {
      var res = await _httpService.get("/getAllNotifications/$user");
      if (res.statusCode == 200) {
        List<Notifications> result = [];
        for (var n in (res.data as List<dynamic>)) {
          var notification = Notifications.fromJsom(n);
          if (notification != null) {
            result.add(notification);
          }
        }
        return result;
      }
    } catch (e) {
      _logger.e(e);
    }
    return [];
  }

  Future<void> sendActivity() async {
    try {
      await _httpService.get("/sendActivity/${_accountRepo.currentUserId}");
    } catch (e) {
      _logger.e(e);
    }
  }

  Future<List<User>> searchInUsers(UserSearchReq userSearchReq) async {
    try {
      List<User> result = [];
      var res =
          await _httpService.post("/searchInUsers", userSearchReq.toJson());
      for (var u in (res.data) as List<dynamic>) {
        result.add(User.fromJson(u));
      }
      return result;
    } catch (e) {
      _logger.e(e);
      return [];
    }
  }

  Future<bool> updateCertified(User user) async {
    try {
      return ((await _httpService.post("/updateCertified/${user.userId}",
                  user.certified!.map((e) => e.name).join(',')))
              .statusCode ==
          200);
    } catch (e) {
      _logger.e(e);
      return false;
    }
  }

  Future<bool> updateCasually(User user) async {
    try {
      return ((await _httpService.post("/updateCasually/${user.userId}",
                  user.casually!.map((e) => e.name).join(',')))
              .statusCode ==
          200);
    } catch (e) {
      _logger.e(e);
      return false;
    }
  }

  Future<bool> updateLook(User user) async {
    try {
      return ((await _httpService.post(
                  "/updateLook/${user.userId}",
                  UpdateLookReq(
                          mate: user.mate,
                          walk: user.walk,
                          playingPartner: user.playingPartner)
                      .toJson()))
              .statusCode ==
          200);
    } catch (e) {
      _logger.e(e);
      return false;
    }
  }

  Future<bool> deleteNotif(int id) async {
    try {
      return ((await _httpService.get("/removeNotification/$id")).statusCode ==
          200);
    } catch (e) {
      return false;
      _logger.e(e);
    }
  }

  Future<Animal?> getAnimalById(int animalId) async {
    try {
      var result = await _httpService.get("/getAnimal/$animalId");
      return Animal.fromJson(result.data);
    } catch (e) {
      _logger.e(e);
    }
  }

  Future<bool> deleteHeath(int id) async {
    try {
      var result = await _httpService.get("/deleteHeath/$id");
      return result.statusCode == 200;
    } catch (e) {
      _logger.e(e);
    }
    return false;
  }
}
