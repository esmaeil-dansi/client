

import 'package:dog_datting_client/dao/StoryDao.dart';
import 'package:dog_datting_client/db/Story.dart';
import 'package:dog_datting_client/models/Location.dart' as m;
import 'package:dog_datting_client/services/HttpService.dart';
import 'package:dog_datting_client/services/fileService.dart';
import 'package:get_it/get_it.dart';
import 'package:geocoding/geocoding.dart';

class UserService {
  final _httpService = GetIt.I.get<HttpService>();

  final _storyDao = GetIt.I.get<StoryDao>();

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
    } catch (e) {}
    return false;
  }

  Future<String?> getNameOfLocation(m.Location location) async {
    try {
      List<Placemark> placemarks = await placemarkFromCoordinates(
        location.latitude,
        location.longitude,
      );
      print(placemarks[0]);
      return placemarks[0].name;
    } catch (err) {}
    return null;
  }
}
