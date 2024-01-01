import 'package:dog_datting_client/utils/constance.dart';
import 'package:hive/hive.dart';

part 'Avatar.g.dart';

@HiveType(typeId: AVATAR_TYPE_ID)
class Avatar {
  @HiveField(0)
  String userId;

  @HiveField(1)
  String fileUuid;

  Avatar({required this.userId, required this.fileUuid});
}
