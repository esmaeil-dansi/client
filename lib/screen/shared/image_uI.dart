import 'dart:io';

import 'package:dog_datting_client/repo/file_repo.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:shimmer/shimmer.dart';

class ImageUi extends StatelessWidget {
  String fileUid;
  double maxWidth;
  double maxHeight;

  final _fileRepo = GetIt.I.get<FileRepo>();

  ImageUi(
      {required this.fileUid,
      this.maxWidth = 300,
      this.maxHeight = 200,
      super.key});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(5),
      child: FutureBuilder(
          future: _fileRepo.getFile(fileUid),
          builder: (c, f) {
            if (f.hasData && f.data != null) {
              return Image.file(
                f.data!,
                cacheHeight: maxHeight.toInt(),
                fit: BoxFit.fill,
                width: maxWidth,
                height: maxHeight,
                cacheWidth: maxWidth.toInt(),
              );
            }
            return Shimmer.fromColors(
              baseColor: Colors.blueGrey,
              highlightColor: Colors.blueGrey.shade100,
              child: Container(
                decoration: BoxDecoration(
                    color: Colors.blueGrey,
                    borderRadius: BorderRadius.circular(5)),
                width: maxWidth,
                height: maxHeight,
                child: SizedBox(
                  width: maxWidth,
                  height: maxHeight,
                ),
              ),
            );
          }),
    );
  }
}
