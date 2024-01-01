// ignore: depend_on_referenced_packages
import 'package:dog_datting_client/utils/constance.dart';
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

  @HiveField(6)
  String link;

  @HiveField(7)
  List<String> itemPath;

  Shop(
      {required this.ownerId,
      required this.title,
      required this.shopId,
      required this.description,
      required this.link,
      required this.itemPath,
      this.avatar = "",
      this.id = 0});

  static Shop? fromJson(Map<String, dynamic> json) {
    try {
      return Shop(
          ownerId: json["ownerId"],
          title: json["name"],
          shopId: json["shopId"],
          id: json["id"],
          itemPath: (json["itemPath"] as List<dynamic>)
              .map((e) => e.toString())
              .toList(),
          description: json["description"],
          avatar: json["avatar"],
          link: json["link"]);
    } catch (e) {
      return null;
    }
  }

  Map<String, dynamic> toJson(String itemsUuid) => {
        "ownerId": ownerId,
        "title": title,
        "shopId": shopId,
        "description": description,
        "avatar": avatar,
        "link": link,
        "itemsUuid": itemsUuid,
      };
}
