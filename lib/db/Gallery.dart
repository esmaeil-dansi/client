import 'package:dog_datting_client/utils/constance.dart';
import 'package:hive/hive.dart';

part 'Gallery.g.dart';

@HiveType(typeId: GALLERY_TYPE_DB_ID)
class Gallery {
  @HiveField(1)
  String fileInfo;

  @HiveField(2)
  String comment;

  @HiveField(3)
  List<String> likedId;

  @HiveField(4)
  String ownerId;

  @HiveField(5)
  int time;

  @HiveField(6)
  int id;

  Gallery(
      {required this.ownerId,
      this.id = 0,
      required this.fileInfo,
      required this.time,
      this.comment = "",
      this.likedId = const []});

  Map<String, dynamic> toJson() => {
        'fileInfo': fileInfo,
        'comment': comment,
      };
}
