import 'package:dog_datting_client/db/Shop.dart';
import 'package:dog_datting_client/screen/shared/image_uI.dart';
import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';

class ShopDetailsPage extends StatelessWidget {
  final Shop shop;

  const ShopDetailsPage(this.shop, {super.key});

  @override
  Widget build(BuildContext context) {
    return CarouselSlider(
      options: CarouselOptions(
        autoPlay: true,
        autoPlayInterval: const Duration(milliseconds: 1700),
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
