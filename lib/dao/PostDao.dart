import 'package:dog_datting_client/db/Location.dart';
import 'package:dog_datting_client/db/Post.dart';
import 'package:flutter/foundation.dart';
import 'package:hive/hive.dart';

import '../db/PostType.dart';

class PostDao {
  Future<List<Post>> getAll() async {
    Box<Post> box = await _open();
    return box.values.toList();
  }

  Future<void> save(Post post) async {
    var box = await _open();
    box.put(post.postId, post);
  }

  Future<void> delete(Post post) async {
    var box = await _open();
    box.delete(post.postId);
  }

  Future<Box<Post>> _open() async {
    try {
      return Hive.openBox<Post>(_key());
    } catch (e) {
      await Hive.deleteBoxFromDisk(_key());
      return Hive.openBox<Post>(_key());
    }
  }

  Future<List<Post>> getUserPosts(String userId) async {
    try {
      var box = await _open();
      return box.values.where((element) => element.ownerId == userId).toList();
    } catch (_) {
      return [];
    }
  }

  Stream<List<Post>> watchOnUserPost(String userId) async* {
    var box = await _open();

    yield box.values.where((element) => element.ownerId == userId).toList();

    yield* box.watch().map((event) =>
        box.values.where((element) => element.ownerId == userId).toList());
  }

  Stream<List<Post>> watch() async* {
    var box = await _open();

    yield sorted(box.values.toList());

    yield* box.watch().map((event) => sorted(box.values.toList()));
  }

  List<Post> sorted(List<Post> posts) {
    posts.sort((a, b) => b.time - a.time);
    return posts;
  }

  String _key() => "posts";

  Future<Post?> getById(String postId) async {
    try {
      var box = await _open();
      return box.get(int.parse(postId));
    } catch (e) {
      return null;
    }
  }
}
