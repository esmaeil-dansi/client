import 'package:dog_datting_client/db/Shop.dart';
import 'package:dog_datting_client/screen/shared/file_ui.dart';
import 'package:dog_datting_client/screen/shared/image_uI.dart';
import 'package:dog_datting_client/screen/shared/loader.dart';
import 'package:flutter/material.dart';
import 'package:flutter_image_slideshow/flutter_image_slideshow.dart';

class ShopDetailsPage extends StatelessWidget {
  final Shop shop;

  const ShopDetailsPage(this.shop, {super.key});

  @override
  Widget build(BuildContext context) {
    return shop.itemPath.isNotEmpty
        ? ImageSlideshow(
            autoPlayInterval: 0,
            isLoop: false,
            children: shop.itemPath
                .map((e) => Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: FileUi(
                        e,
                        defaultIcon: Icons.shopping_cart,
                      ),
                    ))
                .toList(),
          )
        : buildDefaultImage(Icons.shopping_cart);
  }
}
