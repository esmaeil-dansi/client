import 'dart:io';

import 'package:dog_datting_client/repo/file_repo.dart';
import 'package:dog_datting_client/screen/shared/image_uI.dart';
import 'package:dog_datting_client/screen/shared/loader.dart';
import 'package:dog_datting_client/screen/shared/video_palyer_page.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_it/get_it.dart';
import 'package:mime/mime.dart';

class FileUi extends StatelessWidget {
  final String fileUuid;
  final IconData defaultIcon;
  final isClickAble;
  final showInDialog;

  FileUi(this.fileUuid,
      {this.defaultIcon = Icons.home_outlined,
      this.isClickAble = false,
      this.showInDialog = false,
      super.key});

  final _fileRepo = GetIt.I.get<FileRepo>();

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
        future: _fileRepo.getFile(fileUuid),
        builder: (c, s) {
          if (s.hasData && s.data != null) {
            if (fileUuid.isVideo()) {
              return VideoPlayerPage(s.data!.path);
            } else {
              if (isClickAble) {
                return GestureDetector(
                  onTap: () {
                    showDialog(
                        context: context,
                        builder: (c) {
                          return AlertDialog(
                              content: ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: Image(
                                width: Get.width * 0.9,
                                height: Get.height * 0.6,
                                image: Image.file(
                                  File(s.data!.path),
                                ).image),
                          ));
                        });
                  },
                  child: ImageUi(
                    filePath: s.data!.path,
                  ),
                );
              }
              return ImageUi(
                filePath: s.data!.path,
              );
            }
          }
          return buildDefaultImage(defaultIcon, maxWidth: 300, maxHeight: 200);
        });
  }
}

extension FileExtention on String {
  bool isVideo() {
    String? type = lookupMimeType(this);
    if (type != null) {
      return type.contains("video") || type.contains("mp4");
    } else {
      return split(".").last.contains("mp4") || split(".").last.contains("mp4");
    }
  }
}
