import 'package:dog_datting_client/utils/constance.dart';
import 'package:hive/hive.dart';

part 'ShopItem.g.dart';

@HiveType(typeId: SHOP_ITEM_DB_ID)
class ShopItem {
  @HiveField(0)
  String shopId;

  @HiveField(1)
  String details;

  @HiveField(2)
  double price;

  @HiveField(3)
  int id;

  @HiveField(4)
  List<String>? filesUuid = [];

  @HiveField(5)
  String name;

  ShopItem(
      {required this.shopId,
      required this.details,
      required this.price,
      required this.name,
      this.id = 0,
      this.filesUuid});

  Map<String, dynamic> toJson(String fileUuid) => {
        'shopId': shopId,
        'details': details,
        'price': price,
        'name': name,
        'fileUuid': fileUuid,
      };

  static ShopItem? fromJson(json, shopId) {
    try {
      return ShopItem(
        shopId: shopId,
        details: json['details'],
        id: json['id'] as int,
        price: json['price'],
        name: json['name'],
        filesUuid: (json['fileUuids'] as List<dynamic>)
            .map((e) => e.toString())
            .toList(),
      );
    } catch (e) {
      return null;
    }
  }
}
