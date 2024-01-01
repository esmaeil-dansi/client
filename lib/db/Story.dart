import 'package:dog_datting_client/utils/constance.dart';
import 'package:hive/hive.dart';

part 'Story.g.dart';

@HiveType(typeId: STORY_TYPE_ID)
class Story {
  @HiveField(0)
  String userId;

  @HiveField(1)
  String fileInfo;

  @HiveField(3)
  int time;

  @HiveField(4)
  String description;

  Story(
      {required this.userId,
      required this.fileInfo,
      required this.time,
      required this.description});

  Map<String, dynamic> toJson() => {
        'userId': userId,
        'fileInfo': fileInfo,
        'time': time,
        'description': description,
      };
}
