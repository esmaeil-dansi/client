import 'package:dog_datting_client/db/Shop.dart';
import 'package:dog_datting_client/db/ShopItem.dart';
import 'package:hive/hive.dart';

class ShopDao {
  save(Shop shop) async {
    var box = await _open();
    box.put(shop.id, shop);
  }

  String _key() => "shops";

  String _shopItemKey(String shopId) => "shopItem-$shopId";

  Stream<List<Shop>> watchShops() async* {
    var box = await _open();

    yield box.values.toList();

    yield* box.watch().map((event) => box.values.toList());
  }

  Future<Box<Shop>> _open() async {
    try {
      return Hive.openBox<Shop>(_key());
    } catch (e) {
      await Hive.deleteBoxFromDisk(_key());
      return Hive.openBox<Shop>(_key());
    }
  }

  Future<Box<ShopItem>> _openShopItem(String shopId) async {
    try {
      return Hive.openBox<ShopItem>(_shopItemKey(shopId));
    } catch (e) {
      await Hive.deleteBoxFromDisk(_shopItemKey(shopId));
      return Hive.openBox<ShopItem>(_shopItemKey(shopId));
    }
  }

  Future<void> saveShopItem(ShopItem shopItem) async {
    try {
      var box = await _openShopItem(shopItem.shopId);
      await box.put(shopItem.id, shopItem);
    } catch (e) {
      print(e);
    }
  }

  Stream<List<ShopItem>> watchShopItems(String shopId) async* {
    try {
      var box = await _openShopItem(shopId);

      yield box.values.toList();
      yield* box.watch().map((event) => box.values.toList());
    } catch (_) {
      yield [];
    }
  }

  void deleteShop(int shopId) async {
    var box = await _open();
    box.delete(shopId);
  }

  void deleteShopItem(String shopId, int id) async {
    var box = await _openShopItem(shopId);
    box.delete(id);
  }
}
