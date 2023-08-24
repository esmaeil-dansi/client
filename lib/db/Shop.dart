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
  List<String> filesId = [];

  @HiveField(4)
  String description;

  Shop(
      {required this.ownerId,
      required this.title,
      required this.shopId,
      required this.description,
      required this.filesId});
}
