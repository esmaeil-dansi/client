import 'package:dog_datting_client/dao/ShopDao.dart';
import 'package:dog_datting_client/db/Shop.dart';
import 'package:dog_datting_client/db/ShopItem.dart';
import 'package:dog_datting_client/repo/account_repo.dart';
import 'package:dog_datting_client/screen/shared/res.dart';
import 'package:dog_datting_client/services/shop_service.dart';
import 'package:get_it/get_it.dart';

class ShopRepo {
  final _shopService = GetIt.I.get<ShopService>();
  final _shopDao = GetIt.I.get<ShopDao>();
  final _accountRepo = GetIt.I.get<AccountRepo>();

  Future<ResultStatus> createShop(Shop shop) async {
    var res = await _shopService.createShop(shop);
    if (res != null) {
      if (_accountRepo.isAdmin) {
        shop.id = res;
        _shopDao.save(shop);
        return ResultStatus.SUCCESS;
      } else {
        return ResultStatus.ADMIN_APPROVAL;
      }
    }
    return ResultStatus.FAILED;
  }

  Future<void> deleteShop(Shop shop) async {
    try {
      if (await _shopService.deleteShop(shop.id!)) {
        _shopDao.deleteShop(shop.id!);
      }
    } catch (e) {}
  }

  Future<void> deleteShopItem(String shopId, int id) async {
    try {
      if (await _shopService.deleteShopItem(id)) {
        _shopDao.deleteShopItem(shopId, id);
      }
    } catch (e) {}
  }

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
