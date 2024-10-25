import 'package:dog_datting_client/db/AnimalType.dart';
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

  @HiveField(8)
  bool mate;

  @HiveField(9)
  bool walk;

  @HiveField(10)
  bool playingPartner;

  @HiveField(11)
  List<AnimalType>? certified;

  @HiveField(12)
  List<AnimalType>? casually;

  @HiveField(13)
  List<String>? blocked;

  User(
      {required this.userId,
      this.name,
      this.username = "",
      this.mate = false,
      this.casually,
      this.certified,
      this.walk = false,
      this.playingPartner = false,
      this.myFriend,
      this.info,
      this.lastUpdateTime,
        this.blocked,
      this.interests});

  User copy(
          {required String uid,
          String? name,
          bool? myFriend,
          List<String>? interests,
          String? info,
          bool? walk,
          bool? mate,
          bool? playingPartner,
          List<AnimalType>? casually,
          List<AnimalType>? certified,
          List<String >? blocked,
          String? username,
          int? lastUpdateTime}) =>
      User(
          userId: userId,
          mate: mate ?? this.mate,
          walk: walk ?? this.walk,
          playingPartner: playingPartner ?? this.playingPartner,
          casually: casually ?? this.casually,
          certified: certified ?? this.certified,
          name: name ?? this.name,
          info: info ?? this.info,
          username: username ?? this.username,
          myFriend: myFriend ?? this.myFriend,
          blocked: blocked ?? this.blocked,
          interests: interests ?? this.interests,
          lastUpdateTime: lastUpdateTime ?? this.lastUpdateTime);

  factory User.fromJson(dynamic u) => User(
      userId: u["uuid"] ?? "",
      username: u["username"] ?? "",
      name: u["firstname"] ?? "",
      info: u["info"] ?? "",
      mate: u["mate"],
      walk: u["walk"],
      playingPartner: u["playingPartner"],
      certified: (u["certified"] ?? '')
          .toString()
          .split(",")
          .map((e) => convertType(e))
          .toList(),
      casually: (u["casually"] ?? '')
          .toString()
          .split(",")
          .map((e) => convertType(e))
          .toList(),
      interests: (u["interests"] ?? "").split(",")
  );

  static AnimalType convertType(String type) =>
      AnimalType.values.firstWhere((element) => element.name == type);
}
