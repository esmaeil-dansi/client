import 'dart:io';
import 'package:flutter/material.dart';

class ImageUi extends StatelessWidget {
  String filePath;

  ImageUi({required this.filePath, super.key});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Image.file(
          File(filePath),
          cacheHeight: 200,
          fit: BoxFit.fill,
          width: 300,
          height: 200,
          cacheWidth: 300,
        ));
  }
}
