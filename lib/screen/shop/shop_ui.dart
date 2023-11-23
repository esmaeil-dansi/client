import 'package:dog_datting_client/db/Shop.dart';
import 'package:dog_datting_client/repo/AccountRepo.dart';
import 'package:dog_datting_client/repo/shopRepo.dart';
import 'package:dog_datting_client/screen/shared/ImageUI.dart';
import 'package:dog_datting_client/screen/shop/shop_datils.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_it/get_it.dart';

class ShopUi extends StatelessWidget {
  final Shop shop;
  final bool showIcon;

  ShopUi(this.shop, {super.key, this.showIcon = false});

  final _accountRepo = GetIt.I.get<AccountRepo>();
  final _shopRepo = GetIt.I.get<ShopRepo>();

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Padding(
          padding: const EdgeInsets.all(4.0),
          child: ImageUi(fileUid: shop.avatar),
        ),
        Padding(
          padding: const EdgeInsets.all(10.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(shop.title, style: const TextStyle(fontSize: 18)),
              if (showIcon)
                if (shop.ownerId == _accountRepo.currentUserId)
                  Row(
                    children: [
                      IconButton(
                        onPressed: () {
                          _shopRepo.deleteShop(shop);
                        },
                        icon: const Icon(
                          CupertinoIcons.delete,
                          color: Colors.red,
                        ),
                      ),
                      const SizedBox(
                        width: 20,
                      ),
                      ElevatedButton(
                        onPressed: () {
                          Get.to(() => ShopDetailsPage(shop: shop));
                        },
                        child: Text("open".tr),
                      )
                    ],
                  )
                else
                  IconButton(
                    onPressed: () {
                      Get.to(() => ShopDetailsPage(shop: shop));
                    },
                    icon: const Icon(
                      CupertinoIcons.shopping_cart,
                      color: Colors.red,
                    ),
                  )
            ],
          ),
        ),
        const SizedBox(
          height: 2,
        ),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: InputDecorator(
            decoration: InputDecoration(
              labelText: 'description'.tr,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10.0),
              ),
            ),
            child: Text(shop.description, style: const TextStyle(fontSize: 16)),
          ),
        ),
      ],
    );
  }
}
