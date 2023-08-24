import 'package:dog_datting_client/repo/Constance.dart';
import 'package:hive/hive.dart';

part 'PostType.g.dart';

@HiveType(typeId: POST_TYPE_DB_ID)
enum PostType {
  @HiveField(0)
  LOSED,
  @HiveField(1)
  DENGER,
  @HiveField(2)
  PAIRING,
  @HiveField(3)
  BAY,
  @HiveField(4)
  SALE,
  @HiveField(5)
  MAINTENANCE,
}
