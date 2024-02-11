import 'package:flutter/material.dart';
import 'package:get/get.dart';

Widget buildDefaultImage(IconData iconData,
    {double maxWidth = 330, double maxHeight = 200}) {
  return Container(
    decoration: BoxDecoration(
        color: Get.theme.dividerColor, borderRadius: BorderRadius.circular(5)),
    width: maxWidth,
    height: maxHeight,
    child: Icon(
      iconData,
      size: 70,
    ),
  );
}
