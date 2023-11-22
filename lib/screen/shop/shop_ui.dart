import 'package:dog_datting_client/db/Shop.dart';
import 'package:dog_datting_client/screen/shared/ImageUI.dart';
import 'package:dog_datting_client/screen/shop/shop_datils.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ShopUi extends StatelessWidget {
  final Shop shop;

  const ShopUi(this.shop, {super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ImageUi(fileUid: shop.avatar),
        Padding(
          padding: const EdgeInsets.all(10.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(shop.title, style: const TextStyle(fontSize: 18)),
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
        const Divider(),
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
