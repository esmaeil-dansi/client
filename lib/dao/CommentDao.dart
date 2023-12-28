import 'package:dog_datting_client/db/Comment.dart';
import 'package:hive/hive.dart';

class CommentDao {
  String _key() => "comments";

  Future<Box<Comment>> _open() async {
    try {
      return Hive.openBox<Comment>(_key());
    } catch (e) {
      await Hive.deleteBoxFromDisk(_key());
      return Hive.openBox<Comment>(_key());
    }
  }

  Stream<List<Comment>> watchComments(int postId) async* {
    try {
      var box = await _open();
      yield box.values
          .where((element) => int.parse(element.postId) == postId)
          .toList();
      yield* box.watch().map((event) => box.values
          .where((element) => int.parse(element.postId) == postId)
          .toList());
    } catch (_) {}
  }

  Future<void> save(Comment comment) async {
    var box = await _open();
    box.put(comment.time.toString() + comment.from.toString(), comment);
  }
}
