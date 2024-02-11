import 'dart:io';
import 'dart:math';

import 'package:dog_datting_client/dao/PostDao.dart';
import 'package:dog_datting_client/db/Post.dart';
import 'package:dog_datting_client/services/post_service.dart';
import 'package:dog_datting_client/services/location_service.dart';

import 'package:get_it/get_it.dart';
import 'package:logger/logger.dart';

class PostRepo {
  final _postDao = GetIt.I.get<PostDao>();
  final _postService = GetIt.I.get<PostService>();
  final _locationService = GetIt.I.get<LocationService>();
  final _logger = Logger();

  Future<void> updating() async {
    if (Platform.isWindows) {
      _postService.fetchPosts(0);
    } else {
      var hasLocationPermission = await _locationService.shareLocation();
      if (hasLocationPermission) {
        _postService.fetchPosts(0);
      }
    }
  }

  void likePost(Post post) async {
    var res = await _postService.likePost(post.postId!);
    if (res) {
      if (post.isFavorite) {
        post.likesCount = max(post.likesCount - 1, 0);
      } else {
        post.likesCount++;
      }
      post.isFavorite = !post.isFavorite;
      _postDao.save(post);
    }
  }

  Future<List<Post>> getUserPosts(String userId) async {
    return _postDao.getUserPosts(userId);
  }

  Stream<List<Post>> watchMyPosts(String userId) {
    return _postDao.watchOnUserPost(userId);
  }

  Future<void> deletePost(Post post) async {
    if (await _postService.deletePost(post.postId!)) {
      _postDao.delete(post);
    }
  }

  Future<Post?> getPostById(int id) async {
    try {
      return (await _postDao.getById(id.toString()) ??
          await _postService.getPostById(id));
    } catch (e) {
      _logger.e(e);
    }
    return null;
  }
}
