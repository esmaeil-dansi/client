import 'package:dog_datting_client/dao/FileInfoDao.dart';
import 'package:dog_datting_client/dao/PostDao.dart';
import 'package:dog_datting_client/db/FileInfo.dart';
import 'package:dog_datting_client/db/Location.dart';
import 'package:dog_datting_client/db/Post.dart';
import 'package:dog_datting_client/db/PostType.dart';
import 'package:dog_datting_client/repo/account_repo.dart';
import 'package:dog_datting_client/services/http_service.dart';
import 'package:dog_datting_client/services/file_service.dart';
import 'package:get_it/get_it.dart';
import 'package:dog_datting_client/models/Post.dart' as models;
import 'package:logger/logger.dart';

class PostService {
  // Logger logger;
  final _postDao = GetIt.I.get<PostDao>();
  final _fileDao = GetIt.I.get<FileInfoDao>();
  final _fileService = GetIt.I.get<FileService>();
  final _httpService = GetIt.I.get<HttpService>();
  final _accountRepo = GetIt.I.get<AccountRepo>();
  final _logger = Logger();

  Future<void> fetchPosts(int lastPostId) async {
    try {
      final response = await _httpService.get(
        "/fetchPost/${_accountRepo.currentUserId}/${0}",
      );
      _savePosts(response.data);
    } catch (e) {
      _logger.e(e);
    }
  }

  PostType _getPostType(String type) =>
      PostType.values.where((element) => element.name == type).first;

  List<String> _extractFilePath(List<dynamic> p) {
    List<String> uuids = [];
    List<dynamic> u = p;
    for (var element in u) {
      uuids.add(element.toString());
    }

    return uuids;
  }

  Future<void> _savePosts(dynamic data) async {
    for (var element in data as List<dynamic>) {
      await _savePost(element);
    }
  }

  Future<void> _savePost(element) async {
    var s = <String>[];
    var topics = element["topics"];
    if (topics != null && topics.toString().isNotEmpty) {
      for (var t in topics as List<dynamic>) {
        s.add(t.toString());
      }
    }
    await _postDao.save(_decodePost(element, s));
  }

  Post _decodePost(element, List<String> s) {
    return Post(
        ownerId: element["ownerId"] as String,
        commentCount: element["commentsCount"],
        time: element["time"] as int,
        description: element["description"] as String,
        fileUuids: _extractFilePath(element["fileUuids"]),
        type: _getPostType(element["type"] as String),
        postId: element["id"] as int,
        topics: element["topics"] != null ? s : [],
        likesCount: element["likes"],
        isFavorite: element["myFavorite"],
        title: element["title"] ?? "",
        location: Location.fromJson(element["location"]),
        locationInfo: element["locationInfo"] != null
            ? Location.fromJson(element["locationInfo"])
            : null);
  }

  Future<bool> deletePost(int postId) async {
    try {
      return (await _httpService.get(
            "/deletePost/$postId",
          ))
              .statusCode ==
          200;
    } catch (e) {
      _logger.e(e);
    }
    return false;
  }

  Future<(int id, int time)?> uploadPostToServer(Post post) async {
    try {
      var fileUuid = post.fileUuids.isNotEmpty
          ? await _fileService.uploadFilesPacket(post.fileUuids)
          : "";
      if (fileUuid != null) {
        for (var element in post.fileUuids) {
          _fileDao.saveFile(FileInfo(1, element, element, ""));
        }
        models.Post p = models.Post(
            description: post.description,
            fileUuid: fileUuid,
            topics: post.topics,
            location: post.location,
            ownerId: post.ownerId,
            title: post.title,
            locationInfo: post.locationInfo,
            type: post.type);

        final res = await _httpService.post("/savePost", p.toJson());
        return (res.data["id"] as int, res.data["time"] as int);
      }
    } catch (e) {
      _logger.e(e);
    }
    return null;
  }

  Future<bool> likePost(int postId) async {
    try {
      return (await _httpService.post(
                  "/likePost/$postId/${_accountRepo.currentUserId}", ""))
              .statusCode ==
          200;
    } catch (e) {
      _logger.e(e);
    }
    return false;
  }

  Future<Post?> getPostById(int id) async {
    try {
      var res = await _httpService.get("/getPostById/$id");
      await _savePost(res.data);
      return _postDao.getById(id.toString());
    } catch (e) {
      _logger.e(e);
    }
    return null;
  }
}
