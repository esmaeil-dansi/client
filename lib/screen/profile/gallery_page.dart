import 'package:dog_datting_client/db/Gallery.dart';
import 'package:dog_datting_client/repo/account_repo.dart';
import 'package:dog_datting_client/repo/user_repo.dart';
import 'package:dog_datting_client/repo/file_repo.dart';
import 'package:dog_datting_client/screen/shared/file_ui.dart';
import 'package:dog_datting_client/screen/shared/image_uI.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:get/get.dart';

class GalleryPage extends StatelessWidget {
  final Gallery gallery;

  GalleryPage({required this.gallery, super.key});

  final _accountRepo = GetIt.I.get<AccountRepo>();
  final _userRepo = GetIt.I.get<UserRepo>();
  final _fileRepo = GetIt.I.get<FileRepo>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: gallery.ownerId == _accountRepo.currentUserId
            ? [
                TextButton(
                  onPressed: () async {
                    if (await _userRepo.deleteGallery(gallery)) {
                      Get.back();
                    }
                  },
                  child: const Icon(
                    CupertinoIcons.delete,
                    color: Colors.black,
                  ),
                )
              ]
            : null,
      ),
      body: Center(
        child: Container(
          margin: const EdgeInsets.symmetric(vertical: 30, horizontal: 10),
          // width: 250,
          // height: MediaQuery.of(context).s,
          child: Column(
            // alignment: Alignment.center,
            children: [
              FileUi( gallery.fileInfo),
              Center(
                child: Container(
                  width: MediaQuery.of(context).size.width,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: Colors.white.withOpacity(0.7),
                  ),
                  child: Padding(
                    padding:
                        const EdgeInsets.symmetric(vertical: 5, horizontal: 2),
                    child: Center(
                      child: Text(
                        gallery.comment,
                        style: const TextStyle(color: Colors.black),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
