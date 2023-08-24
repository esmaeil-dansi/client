import 'package:dog_datting_client/repo/Constance.dart';
import 'package:hive/hive.dart';

part 'User.g.dart';

@HiveType(typeId: USER_DB_ID)
class User {
  @HiveField(0)
  int userId;

  @HiveField(1)
  String name;

  User(this.userId, this.name);
}
