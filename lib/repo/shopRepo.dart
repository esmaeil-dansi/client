import 'package:dog_datting_client/dao/ShopDao.dart';
import 'package:dog_datting_client/db/Shop.dart';
import 'package:dog_datting_client/db/ShopItem.dart';
import 'package:dog_datting_client/services/shopService.dart';
import 'package:get_it/get_it.dart';

class ShopRepo {
  final _shopService = GetIt.I.get<ShopService>();
  final _shopDao = GetIt.I.get<ShopDao>();

  Future<bool> createShop(Shop shop) => _shopService.createShop(shop);

  Future<bool> deleteShop(Shop shop) => _shopService.deleteShop(shop);

  Stream<List<ShopItem>> watchShopItems(String shopId) =>
      _shopDao.watchShopItems(shopId);

  Future<void> fetchShops() async {
    for (var shop in await _shopService.fetchShops()) {
      _shopDao.save(shop);
    }
  }

  Future<void> fetchShopItems(String shopId) async {
    for (var item in await _shopService.fetchShopItems(shopId)) {
      _shopDao.saveShopItem(item);
    }
  }

  Future<bool> uploadNewShopItem(ShopItem shopItem) async {
    try {
      var id = await _shopService.uploadNewShopItem(shopItem);
      if (id != null) {
        shopItem.id = id;
        await _shopDao.saveShopItem(shopItem);
        return true;
      }
    } catch (e) {
      print(e);
    }
    return false;
  }
}
