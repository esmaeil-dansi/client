import 'package:dog_datting_client/db/Shop.dart';
import 'package:dog_datting_client/db/ShopItem.dart';
import 'package:dog_datting_client/repo/AccountRepo.dart';
import 'package:dog_datting_client/repo/shopRepo.dart';
import 'package:dog_datting_client/screen/shared/ImageUI.dart';
import 'package:dog_datting_client/screen/shared/loader.dart';
import 'package:dog_datting_client/screen/shop/add_shop_item_page.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_paypal/flutter_paypal.dart';
import 'package:flutter_image_slideshow/flutter_image_slideshow.dart';
import 'package:get/get.dart';
import 'package:get_it/get_it.dart';
import 'package:badges/badges.dart' as badges;

class ShopDetailsPage extends StatefulWidget {
  final Shop shop;

  const ShopDetailsPage({super.key, required this.shop});

  @override
  State<ShopDetailsPage> createState() => _ShopDetailsPageState();
}

class _ShopDetailsPageState extends State<ShopDetailsPage> {
  final _selectedItems = [].obs;
  final _shopRepo = GetIt.I.get<ShopRepo>();
  final _accountRepo = GetIt.I.get<AccountRepo>();

  @override
  void initState() {
    _shopRepo.fetchShopItems(widget.shop.shopId);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
          onPressed: () {
            Get.to(() => AddShopItemPage(shop: widget.shop));
          },
          child: widget.shop.ownerId == _accountRepo.currentUserId
              ? const Icon(CupertinoIcons.add_circled)
              : const SizedBox.shrink()),
      appBar: AppBar(
        title: Text(widget.shop.title),
        actions: [
          Obx(() => _selectedItems.isNotEmpty
              ? GestureDetector(
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (BuildContext context) => UsePaypal(
                            sandboxMode: true,
                            clientId:
                                "AW1TdvpSGbIM5iP4HJNI5TyTmwpY9Gv9dYw8_8yW5lYIbCqf326vrkrp0ce9TAqjEGMHiV3OqJM_aRT0",
                            secretKey:
                                "EHHtTDjnmTZATYBPiGzZC_AZUfMpMAzj2VZUeqlFUrRJA_C0pQNCxDccB5qoRQSEdcOnnKQhycuOWdP9",
                            returnURL: "https://samplesite.com/return",
                            cancelURL: "https://samplesite.com/cancel",
                            transactions: const [
                              {
                                "amount": {
                                  "total": '10.12',
                                  "currency": "USD",
                                  "details": {
                                    "subtotal": '10.12',
                                    "shipping": '0',
                                    "shipping_discount": 0
                                  }
                                },
                                "description":
                                    "The payment transaction description.",
                                // "payment_options": {
                                //   "allowed_payment_method":
                                //       "INSTANT_FUNDING_SOURCE"
                                // },
                                "item_list": {
                                  "items": [
                                    {
                                      "name": "A demo product",
                                      "quantity": 1,
                                      "price": '10.12',
                                      "currency": "USD"
                                    }
                                  ],

                                  // shipping address is not required though
                                  "shipping_address": {
                                    "recipient_name": "Jane Foster",
                                    "line1": "Travis County",
                                    "line2": "",
                                    "city": "Austin",
                                    "country_code": "US",
                                    "postal_code": "73301",
                                    "phone": "+00000000",
                                    "state": "Texas"
                                  },
                                }
                              }
                            ],
                            note: "Contact us for any questions on your order.",
                            onSuccess: (Map params) async {
                              print("onSuccess: $params");
                            },
                            onError: (error) {
                              print("onError: $error");
                            },
                            onCancel: (params) {
                              print('cancelled: $params');
                            }),
                      ),
                    );
                  },
                  child: badges.Badge(
                    // position: badges.BadgePosition.topEnd(top: 10, en),
                    showBadge: true,
                    ignorePointer: true,
                    onTap: () {},
                    badgeContent: Padding(
                      padding: const EdgeInsets.all(3.0),
                      child: Text(_selectedItems.length.toString()),
                    ),
                    badgeAnimation: const badges.BadgeAnimation.rotation(
                      animationDuration: Duration(milliseconds: 500),
                      colorChangeAnimationDuration: Duration(milliseconds: 400),
                      loopAnimation: false,
                      curve: Curves.easeInOut,
                      colorChangeAnimationCurve: Curves.easeInCubic,
                    ),
                    badgeStyle: badges.BadgeStyle(
                      shape: badges.BadgeShape.circle,
                      badgeColor: Colors.blue,
                      padding: const EdgeInsets.all(2),
                      borderRadius: BorderRadius.circular(50),
                      borderSide:
                          const BorderSide(color: Colors.white, width: 1),
                      // borderGradient: const badges.BadgeGradient.linear(
                      //     colors: [Colors.red, Colors.black]),
                      // badgeGradient: const badges.BadgeGradient.linear(
                      //   colors: [Colors.blue, Colors.yellow],
                      //   begin: Alignment.topCenter,
                      //   end: Alignment.bottomCenter,
                      // ),
                      elevation: 4,
                    ),
                    child: const Icon(
                      CupertinoIcons.shopping_cart,
                      color: Colors.red,
                      size: 27,
                    ),
                  ),
                )
              : const SizedBox.shrink()),
          const SizedBox(
            width: 10,
          ),
        ],
      ),
      body: StreamBuilder<List<ShopItem>>(
          stream: _shopRepo.watchShopItems(widget.shop.shopId),
          builder: (context, snapshot) {
            return ListView.separated(
                itemBuilder: (c, i) {
                  ShopItem shopItem = snapshot.data![i];
                  return Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(mainAxisSize: MainAxisSize.min, children: [
                      Padding(
                        padding: const EdgeInsets.all(10),
                        child: shopItem.filesUuid?.isNotEmpty ?? false
                            ? ImageSlideshow(
                                autoPlayInterval: 4000,
                                isLoop: true,
                                children: shopItem.filesUuid!
                                    .map((e) => ImageUi(fileUid: e))
                                    .toList(),
                              )
                            : buildLoader(),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(10.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(shopItem.name),
                            IconButton(
                                onPressed: () {
                                  if (widget.shop.shopId ==
                                      _accountRepo.currentUserId) {
                                    _shopRepo.deleteShopItem(
                                        widget.shop.shopId, shopItem.id);
                                  } else {
                                    if (_selectedItems.contains(shopItem)) {
                                      _selectedItems.remove(shopItem);
                                    } else {
                                      _selectedItems.add(shopItem);
                                    }
                                  }
                                },
                                icon: widget.shop.shopId ==
                                        _accountRepo.currentUserId
                                    ? const Icon(CupertinoIcons.delete,
                                        color: Colors.red)
                                    : Obx(() => _selectedItems
                                            .contains(shopItem)
                                        ? const Icon(Icons.remove_circle,
                                            color: Colors.blue)
                                        : const Icon(Icons.add_circle_outline,
                                            color: Colors.red)))
                          ],
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(shopItem.price.toString()),
                      const SizedBox(height: 3),
                      Text(shopItem.details.toString()),
                    ]),
                  );
                },
                separatorBuilder: (c, i) => const Divider(),
                itemCount: snapshot.data?.length ?? 0);
          }),
    );
  }
}
