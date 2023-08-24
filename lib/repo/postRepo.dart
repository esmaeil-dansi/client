import 'package:dog_datting_client/dao/PostDao.dart';
import 'package:dog_datting_client/db/Post.dart';
import 'package:dog_datting_client/db/PostType.dart';
import 'package:dog_datting_client/services/postService.dart';
import 'package:get_it/get_it.dart';

class PostRepo {
  final _postDao = GetIt.I.get<PostDao>();
  final _postService = GetIt.I.get<PostService>();

  void fetchPosts() {
    _postService.fetchPosts(0);
  }

  Future<List<Post>> getUserPosts(String userId) async {
    return _postDao.getUserPosts(userId);
  }
}
