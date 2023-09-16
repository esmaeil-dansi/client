import 'package:dog_datting_client/db/Gallery.dart';
import 'package:dog_datting_client/repo/AccountRepo.dart';
import 'package:dog_datting_client/repo/UserRepo.dart';
import 'package:dog_datting_client/repo/fileRepo.dart';
import 'package:dog_datting_client/screen/shared/ImageUI.dart';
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
        flexibleSpace: Container(
          decoration:  BoxDecoration(
            gradient: LinearGradient(
              begin: FractionalOffset(0.0, 0.0),
              end: FractionalOffset(1.0, 1.0),
              colors: <Color>[
                Colors.deepPurple.shade400,
                Colors.blue,
              ],
              stops: <double>[0.0, 1.0],
              tileMode: TileMode.decal,
            ),
          ),
        ),
        actions: gallery.ownerId == _accountRepo.currentUserId
            ? [
                TextButton(
                  onPressed: () async {
                    if (await _userRepo.deleteGallery(gallery)) {
                      Get.back();
                    }
                  },
                  child: Icon(CupertinoIcons.delete,color: Colors.black,),
                )
              ]
            : null,
      ),
      body: Center(
        child: Container(
          margin: const EdgeInsets.symmetric(vertical: 30, horizontal: 10),
          // width: 250,
          // height: MediaQuery.of(context).s,
          child: Stack(
            alignment: Alignment.center,
            children: [
              ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: FutureBuilder(
                    future: _fileRepo.getFile(gallery.fileInfo),
                    builder: (c, s) {
                      if (s.hasData && s.data != null) {
                        return Image.file(
                          s.data!,
                          // cacheHeight: maxHeight.toInt(),
                          fit: BoxFit.cover,
                          // cacheWidth: maxWidth.toInt(),
                        );
                      }
                      return const Center(child: CircularProgressIndicator());
                    },
                  )),
              Positioned(
                bottom: 0,
                child: Container(
                  width: MediaQuery.of(context).size.width,

                  decoration: new BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: Colors.white.withOpacity(0.7),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 5,horizontal: 20),
                    child: Text(
                      gallery.comment+"\n"+"\n"+gallery.comment,
                      style: TextStyle(color: Colors.black),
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
