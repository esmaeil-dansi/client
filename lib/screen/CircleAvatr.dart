import 'dart:io';

import 'package:dog_datting_client/repo/fileRepo.dart';
import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';

import 'package:dog_datting_client/repo/AccountRepo.dart';
import 'package:dog_datting_client/screen/loginPage.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';

class Avatar extends StatelessWidget {
  final String uuid;
  final double r;

  Avatar(this.uuid, {super.key, this.r = 35});

  final _fileRepo = GetIt.I.get<FileRepo>();

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<File?>(
        future: _fileRepo.getAvatar(uuid),
        builder: (c, s) {
          if (s.hasData && s.data != null) {
            return CircleAvatar(
              maxRadius: r,
              backgroundImage: Image.file(s.data!).image,
            );
          }
          return CircleAvatar(
            maxRadius: r,
            child: Icon(CupertinoIcons.person,size: r,),
          );
        });
  }
}
