import 'package:dog_datting_client/dao/FileInfoDao.dart';
import 'package:dog_datting_client/dao/PostDao.dart';
import 'package:dog_datting_client/db/FileInfo.dart';
import 'package:dog_datting_client/db/Location.dart';
import 'package:dog_datting_client/db/Post.dart';
import 'package:dog_datting_client/db/PostType.dart';
import 'package:dog_datting_client/services/HttpService.dart';
import 'package:dog_datting_client/services/fileService.dart';
import 'package:get_it/get_it.dart';
import 'package:dog_datting_client/models/Post.dart' as models;

class PostService {
  // Logger logger;
  final _postDao = GetIt.I.get<PostDao>();
  final _fileDao = GetIt.I.get<FileInfoDao>();
  final _fileService = GetIt.I.get<FileService>();
  final _httpService = GetIt.I.get<HttpService>();

  Future<void> fetchPosts(int lastPostId) async {
    try {
      final response = await _httpService.get(
        "/fetchPost/${0}",
      );
      _savePosts(response.data);
    } catch (e) {
      print(e.toString());
    }
  }

  PostType getPostType(String type) {
    switch (type) {
      case "SALE":
        return PostType.SALE;
      case "BAY":
        return PostType.BAY;
      case "DENGER":
        return PostType.DENGER;
      case "LOSED":
        return PostType.LOSED;
      case "MAINTENANCE":
        return PostType.MAINTENANCE;
      case "PAIRING":
        return PostType.PAIRING;
    }
    return PostType.SALE;
  }

  List<String> _extractFilePath(List<dynamic> p) {
    List<String> uuids = [];
    List<dynamic> u = p as List<dynamic>;
    u.forEach((element) {
      print(element);
      uuids.add(element.toString());
    });

    return uuids;
  }

  void _savePosts(dynamic data) {
    List<dynamic> posts = data as List<dynamic>;

    for (var element in posts) {
      Post post = Post(
        ownerId: element["ownerId"] as String,
        time: element["time"] as int,
        description: element["description"] as String,
        fileUuids: _extractFilePath(element["fileUuids"]),
        type: getPostType(element["type"] as String),
        postId: element["id"] as int,
        title: element["title"] ?? "",
        location: Location(
            lat: element["location"]["lat"] as double,
            lon: element["location"]["lon"] as double),
      );

      _postDao.save(post);
    }
  }

  Future<bool> deletePost(int postId) async {
    try {
      var res = await _httpService.post("/deletePost/$postId", "");
      if (res.statusCode == 200) {
        return true;
      }
    } catch (e) {
      print(e.toString());
    }
    return false;
  }

  Future<(int id, int time)?> uploadPostToServer(Post post) async {
    try {
      var fileUuid = post.fileUuids.isNotEmpty
          ? await _fileService.uploadPostFiles(post.fileUuids)
          : "";
      if (fileUuid != null) {
        for (var element in post.fileUuids) {
          _fileDao.saveFile(FileInfo(1, element, element, ""));
        }
        models.Post p = models.Post(
            description: post.description,
            fileUuid: fileUuid,
            location:
                models.Location(lat: post.location.lat, lon: post.location.lon),
            ownerId: post.ownerId,
            title: post.title,
            type: post.type);

        final res = await _httpService.post("/savePost", p.toJson());
        return (res.data["id"] as int, res.data["time"] as int);
      }
    } catch (e) {
      print(e.toString());
    }
    return null;
  }
}
