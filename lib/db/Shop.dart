// ignore: depend_on_referenced_packages
import 'package:dog_datting_client/repo/Constance.dart';
import 'package:hive/hive.dart';

part 'Shop.g.dart';

@HiveType(typeId: SHOP_DB_ID)
class Shop {
  @HiveField(0)
  String ownerId;

  @HiveField(1)
  String title;

  @HiveField(2)
  String shopId;

  @HiveField(3)
  String avatar;

  @HiveField(4)
  String description;

  @HiveField(5)
  int? id;

  Shop(
      {required this.ownerId,
      required this.title,
      required this.shopId,
      required this.description,
      this.avatar = "",
      this.id = 0});

  static Shop? fromJson(Map<String, dynamic> json) {
    try {
      return Shop(
          ownerId: json["ownerId"],
          title: json["name"],
          shopId: json["shopId"],
          id: json["id"],
          description: json["description"],
          avatar: json["avatar"]);
    } catch (e) {
      return null;
    }
  }

  Map<String, dynamic> toJson() => {
        "ownerId": ownerId,
        "title": title,
        "shopId": shopId,
        "description": description,
        "avatar": avatar
      };
}
