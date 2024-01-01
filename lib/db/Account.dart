import 'package:dog_datting_client/utils/constance.dart';
import 'package:hive/hive.dart';

part 'Account.g.dart';

@HiveType(typeId: ACCOUNT_DB_ID)
class Account {
  @HiveField(0)
  String id;

  @HiveField(1)
  String name;

  @HiveField(2)
  String email;

  @HiveField(3)
  bool isLogged;

  @HiveField(4)
  String username;

  @HiveField(5)
  bool isAdmin;

  Account(
      {this.id = "",
      this.name = "",
      required this.email,
      this.isAdmin = false,
      this.username = "",
      this.isLogged = false});
}
