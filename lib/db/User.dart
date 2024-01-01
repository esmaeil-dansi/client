import 'package:dog_datting_client/utils/constance.dart';
import 'package:hive/hive.dart';

part 'User.g.dart';

@HiveType(typeId: USER_DB_ID)
class User {
  @HiveField(0)
  String userId;

  @HiveField(1)
  String? name;

  @HiveField(2)
  bool? myFriend;

  @HiveField(3)
  String? info;

  @HiveField(5)
  List<String>? interests = [];

  @HiveField(6)
  int? lastUpdateTime;

  @HiveField(7)
  String username;

  User(
      {required this.userId,
      this.name,
      this.username = "",
      this.myFriend,
      this.info,
      this.lastUpdateTime,
      this.interests});

  User copy(
          {required String uid,
          String? name,
          bool? myFriend,
          List<String>? interests,
          String? info,
          String? username,
          int? lastUpdateTime}) =>
      User(
          userId: userId,
          name: name ?? this.name,
          info: info ?? this.info,
          username: username ?? this.username,
          myFriend: myFriend ?? this.myFriend,
          interests: interests ?? this.interests,
          lastUpdateTime: lastUpdateTime ?? this.lastUpdateTime);
}
