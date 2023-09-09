import 'package:dog_datting_client/dao/AnimalDao.dart';
import 'package:dog_datting_client/dao/StoryDao.dart';
import 'package:dog_datting_client/db/Animal.dart';
import 'package:dog_datting_client/db/Story.dart';
import 'package:dog_datting_client/db/User.dart';
import 'package:dog_datting_client/models/Location.dart' as m;
import 'package:dog_datting_client/repo/AccountRepo.dart';
import 'package:dog_datting_client/services/HttpService.dart';
import 'package:dog_datting_client/services/fileService.dart';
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
      var res = await _httpService.get("/fetchAnimals");
      //todo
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
