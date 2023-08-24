import 'package:dog_datting_client/repo/Constance.dart';
import 'package:hive/hive.dart';

part 'ShopCommodity.g.dart';

@HiveType(typeId: SHOP_COMMODITY_DB_ID)
class ShopCommodity {
  @HiveField(0)
  String shopId;

  @HiveField(1)
  String details;

  @HiveField(2)
  double price;

  @HiveField(3)
  String shopCommodityId;

  @HiveField(4)
  List<String>? filesUuid = [];

  ShopCommodity(
      {required this.shopId,
      required this.details,
      required this.price,
      required this.shopCommodityId,
      this.filesUuid});
}
