import 'package:dog_datting_client/db/Shop.dart';
import 'package:dog_datting_client/repo/account_repo.dart';
import 'package:dog_datting_client/repo/shop_repo.dart';
import 'package:dog_datting_client/screen/shared/ImageUI.dart';
import 'package:dog_datting_client/screen/shop/shop_datils.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_image_slideshow/flutter_image_slideshow.dart';
import 'package:get/get.dart';
import 'package:get_it/get_it.dart';

class ShopUi extends StatelessWidget {
  final Shop shop;
  final bool showIcon;

  ShopUi(this.shop, {super.key, this.showIcon = false});

  final _accountRepo = GetIt.I.get<AccountRepo>();
  final _shopRepo = GetIt.I.get<ShopRepo>();

  final _showDescription = false.obs;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      // mainAxisSize: MainAxisSize.min,
      children: [
        if (!showIcon)
          ImageUi(fileUid: shop.avatar)
        else
          ImageSlideshow(
            autoPlayInterval: 7000,
            isLoop: true,
            children: [ImageUi(fileUid: shop.avatar)],
          ),
        Padding(
          padding: const EdgeInsets.all(10.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Text(shop.title, style: const TextStyle(fontSize: 18)),
                  IconButton(
                    icon: const Icon(
                      Icons.expand_circle_down,
                      size: 18,
                    ),
                    onPressed: () {
                      _showDescription.value = !_showDescription.value;
                    },
                  ),
                ],
              ),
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
        Obx(
          () => _showDescription.value
              ? Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(shop.description,
                      style: const TextStyle(fontSize: 16)),
                )
              : const SizedBox.shrink(),
        ),
      ],
    );
  }
}
