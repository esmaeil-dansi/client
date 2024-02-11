import 'package:dog_datting_client/repo/file_repo.dart';
import 'package:dog_datting_client/screen/shared/loader.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';

class ImageUi extends StatelessWidget {
  String fileUid;
  double maxWidth;
  double maxHeight;
  IconData defaultIcon;

  ImageUi(
      {required this.fileUid,
      this.maxWidth = 300,
      this.maxHeight = 200,
      this.defaultIcon = Icons.home_outlined,
      super.key});

  final _fileRepo = GetIt.I.get<FileRepo>();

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
            return buildDefaultImage(defaultIcon,
                maxWidth: maxWidth, maxHeight: maxHeight);
          }),
    );
  }
}
