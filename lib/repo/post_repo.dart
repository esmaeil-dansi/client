import 'dart:math';

import 'package:dog_datting_client/dao/PostDao.dart';
import 'package:dog_datting_client/db/Post.dart';
import 'package:dog_datting_client/db/PostType.dart';
import 'package:dog_datting_client/services/post_service.dart';
import 'package:flex_color_scheme/flex_color_scheme.dart';
import 'package:get_it/get_it.dart';

class PostRepo {
  final _postDao = GetIt.I.get<PostDao>();
  final _postService = GetIt.I.get<PostService>();

  void fetchPosts() {
    _postService.fetchPosts(0);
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
    var res = await _postService.deletePost(post.postId!);
    if (res) {
      _postDao.delete(post);
    }
  }
}
