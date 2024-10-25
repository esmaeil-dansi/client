import 'dart:io';

import 'package:dog_datting_client/repo/file_repo.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:get_it/get_it.dart';

class Avatar extends StatelessWidget {
  final String uuid;
  final double r;
  final bool isAvatar;
  final IconData defaultIcon;

  Avatar(this.uuid,
      {super.key,
      this.r = 35,
      this.isAvatar = true,
      this.defaultIcon = CupertinoIcons.person});

  final _fileRepo = GetIt.I.get<FileRepo>();

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<dynamic>(
        stream: _fileRepo.watch(uuid),
        builder: (context, snapshot) {
          return FutureBuilder<File?>(
              future: _fileRepo.getAvatar(uuid, isAvatar: isAvatar),
              builder: (c, s) {
                if (s.hasData && s.data != null) {
                  return CircleAvatar(
                    maxRadius: r,
                    backgroundImage: Image.file(s.data!).image,
                  );
                }
                return CircleAvatar(
                  maxRadius: r,
                  child: Icon(
                    defaultIcon,
                    size: r,
                  ),
                );
              });
        });
  }
}
