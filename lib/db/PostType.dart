import 'package:dog_datting_client/utils/constance.dart';
import 'package:hive/hive.dart';

part 'PostType.g.dart';

@HiveType(typeId: POST_TYPE_DB_ID)
enum PostType {
  @HiveField(0)
  LOST,
  @HiveField(1)
  DANGER,
  @HiveField(2)
  DATING,
  @HiveField(3)
  BAY,
  @HiveField(4)
  SALE,

}
