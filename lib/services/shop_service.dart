import 'package:dog_datting_client/db/Shop.dart';
import 'package:dog_datting_client/db/ShopItem.dart';
import 'package:dog_datting_client/screen/shared/res.dart';
import 'package:dog_datting_client/services/http_service.dart';
import 'package:dog_datting_client/services/file_service.dart';
import 'package:get_it/get_it.dart';
import 'package:logger/logger.dart';

class ShopService {
  final _httpService = GetIt.I.get<HttpService>();
  final _fileService = GetIt.I.get<FileService>();
  final _logger = Logger();

  Future<int?> createShop(Shop shop) async {
    try {
      String fileUuid = "";
      String itemUuid = "";
      if (shop.avatar.isNotEmpty) {
        fileUuid = await _fileService.uploadFile(shop.avatar) ?? "";
      }
      if (shop.itemPath.isNotEmpty) {
        itemUuid = (await _fileService.uploadFilesPacket(shop.itemPath)) ?? "";
      }
      shop.avatar = fileUuid;
      var response =
          await _httpService.post("/createNewShop", shop.toJson(itemUuid));
      return response.data as int;
    } catch (e) {
      _logger.e(e);
    }
    return null;
  }

  Future<bool> deleteShopItem(int id) async {
    try {
      await _httpService.get("/deleteShopItem/$id");
      return true;
    } catch (e) {
      print(e);
    }
    return false;
  }

  Future<bool> deleteShop(int id) async {
    try {
      await _httpService.get("/deleteShop/$id");
      return true;
    } catch (e) {
      print(e);
    }
    return false;
  }

  Future<List<Shop>> fetchShops() async {
    List<Shop> res = [];
    try {
      var response = await _httpService.get('/fetchShops/0');
      if (response.statusCode == 200) {
        List<dynamic> data = response.data as List<dynamic>;
        for (var json in data) {
          var shop = Shop.fromJson(json);
          if (shop != null) {
            res.add(shop);
          }
        }
      }
    } catch (e) {
      print(e);
    }
    return res;
  }

  Future<int?> uploadNewShopItem(ShopItem shopItem) async {
    try {
      String fileUuid = "";
      if (shopItem.filesUuid?.isNotEmpty ?? false) {
        fileUuid =
            await _fileService.uploadFilesPacket(shopItem.filesUuid!) ?? "";
      }
      var response = await _httpService.post(
          "/createNewShopItem", shopItem.toJson(fileUuid));
      return response.data as int?;
    } catch (e) {
      print(e);
    }
    return null;
  }

  Future<List<ShopItem>> fetchShopItems(String shopId) async {
    var result = <ShopItem>[];
    try {
      var response = await _httpService.get('/getShopItems/$shopId');
      if (response.statusCode == 200) {
        List<dynamic> data = response.data as List<dynamic>;
        for (var json in data) {
          var shop = ShopItem.fromJson(json, shopId);
          if (shop != null) {
            result.add(shop);
          }
        }
      }
    } catch (e) {
      print(e);
    }
    return result;
  }
}
