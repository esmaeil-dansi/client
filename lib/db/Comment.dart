import 'package:dog_datting_client/utils/constance.dart';
import 'package:hive/hive.dart';

part 'Comment.g.dart';

@HiveType(typeId: COMMENT_DB_ID)
class Comment {
  @HiveField(0)
  String commentId;

  @HiveField(1)
  String body;
  @HiveField(2)
  String postId;
  @HiveField(3)
  String from;

  @HiveField(4)
  int time;

  Comment(
      {required this.commentId,
      required this.body,
      required this.postId,
      required this.from,
      required this.time});
}
