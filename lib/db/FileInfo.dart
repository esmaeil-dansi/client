import 'package:dog_datting_client/utils/constance.dart';
import 'package:hive/hive.dart';

part 'FileInfo.g.dart';

@HiveType(typeId: FILE_INFO_DB_ID)
class FileInfo {
  @HiveField(0)
  int id;

  @HiveField(1)
  String name;

  @HiveField(2)
  String details;

  @HiveField(3)
  String ownerId;

  FileInfo(
    this.id,
    this.name,
    this.details,
    this.ownerId,
  );
}
