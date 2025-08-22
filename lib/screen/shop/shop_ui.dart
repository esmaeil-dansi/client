import 'package:dog_datting_client/db/Shop.dart';
import 'package:dog_datting_client/repo/account_repo.dart';
import 'package:dog_datting_client/repo/shop_repo.dart';
import 'package:dog_datting_client/screen/circle_avatar.dart';
import 'package:dog_datting_client/screen/shared/file_ui.dart';
import 'package:dog_datting_client/screen/shop/shop_datils.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_it/get_it.dart';
import 'package:logger/logger.dart';
import 'package:url_launcher/url_launcher.dart';

class ShopUi extends StatelessWidget {
  final Shop shop;
  final bool showIcon;

  ShopUi(this.shop, {super.key, this.showIcon = false});

  final _accountRepo = GetIt.I.get<AccountRepo>();
  final _shopRepo = GetIt.I.get<ShopRepo>();

  final _showDescription = false.obs;

  final _logger = Logger();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
            decoration: BoxDecoration(
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black54,
                    spreadRadius: 0,
                    blurRadius: 1,
                    offset: Offset(0, 2),
                  ),
                ],
                border: Border.all(color: Colors.black26, width: 1),
                borderRadius: BorderRadius.circular(20)),
            child: FileUi(shop.avatar)),
        // Center(child: Avatar(shop.avatar, r: 70,isAvatar: false,)),
        const SizedBox(
          height: 20,
        ),
        // ShopDetailsPage(
        //   shop,
        // ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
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
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Row(
                    children: [
                      if (shop.ownerId == _accountRepo.currentUserId)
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
                        onPressed: () async {
                          try {
                            await launchUrl(Uri.parse(shop.link));
                          } catch (e) {
                            _logger.e(e);
                          }
                        },
                        child: Text("open".tr),
                      )
                    ],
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
