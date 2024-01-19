import 'package:dog_datting_client/db/Shop.dart';
import 'package:dog_datting_client/screen/shared/image_uI.dart';
import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter_image_slideshow/flutter_image_slideshow.dart';

class ShopDetailsPage extends StatelessWidget {
  final Shop shop;

  const ShopDetailsPage(this.shop, {super.key});

  @override
  Widget build(BuildContext context) {
    return ImageSlideshow(
      autoPlayInterval: 0,
      isLoop: false,
      children: shop.itemPath
          .map((e) => Padding(
                padding: const EdgeInsets.all(8.0),
                child: ImageUi(fileUid: e),
              ))
          .toList(),
    );
    CarouselSlider(
      options: CarouselOptions(
        autoPlay: true,
        autoPlayInterval: const Duration(milliseconds: 0),
        aspectRatio: 2.0,
        enlargeCenterPage: true,
      ),
      items: getImageSliders(),
    );
  }

  List<Widget> getImageSliders() => shop.itemPath
      .map((item) => Container(
            margin: const EdgeInsets.all(5.0),
            child: ClipRRect(
                borderRadius: const BorderRadius.all(Radius.circular(5.0)),
                child: Stack(
                  children: <Widget>[
                    ImageUi(fileUid: item),
                  ],
                )),
          ))
      .toList();
}
