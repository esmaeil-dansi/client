import 'package:dog_datting_client/db/Location.dart';
import 'package:dog_datting_client/db/PostType.dart';
import 'package:dog_datting_client/repo/Constance.dart';
import 'package:hive/hive.dart';

part 'Post.g.dart';

@HiveType(typeId: POST_DB_ID)
class Post {
  @HiveField(0)
  String ownerId;

  @HiveField(1)
  String description;

  @HiveField(2)
  List<String> fileUuids;

  @HiveField(3)
  int? postId;

  @HiveField(4)
  PostType type;

  @HiveField(5)
  int time;

  @HiveField(6)
  bool isFavorite;

  @HiveField(7)
  Location location;

  @HiveField(10)
  String title;
  @HiveField(11)
  Location? locationInfo;

  @HiveField(13)
  List<String> topics;

  @HiveField(12)
  int likesCount = 0;

  @HiveField(13)
  int commentCount = 0;

  Post(
      {required this.ownerId,
      required this.description,
      required this.fileUuids,
      required this.type,
      required this.time,
      required this.title,
      this.postId = 0,
      required this.topics,
      this.likesCount = 0,
      this.commentCount = 0,
      this.locationInfo,
      required this.location,
      this.isFavorite = false});
}
