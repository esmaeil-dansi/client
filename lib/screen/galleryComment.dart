import 'dart:io';

import 'package:dog_datting_client/repo/UserRepo.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_it/get_it.dart';

class GalleryComment extends StatelessWidget {
  String filePath;

  GalleryComment({required this.filePath, super.key});

  final _userRepo = GetIt.I.get<UserRepo>();
  final _textController = TextEditingController();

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
        title: const Text('New photo'),
      ),
      body: Stack(
        // mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: Column(
              children: [
                Image.file(
                  File(filePath), fit: BoxFit.fitWidth,
                  // width: 200,
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Align(
              alignment: Alignment.bottomCenter,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Container(
                      color: Colors.black26,
                      child: TextField(
                        controller: _textController,
                        maxLines: 3,style: TextStyle(color: Colors.white),

                        minLines: 2,
                        decoration: InputDecoration(
                          labelText: "description",
                          border: OutlineInputBorder(
                            borderSide:
                                const BorderSide(width: 3, color: Colors.white),
                            //<-- SEE HERE
                            borderRadius: BorderRadius.circular(5.0),
                          ),
                        ),
                      ),
                    ),
                  ),
                  ElevatedButton(
                      style: ElevatedButton.styleFrom(
                          minimumSize:
                              Size(MediaQuery.of(context).size.width, 55),
                          backgroundColor: Colors.green),
                      child: const Text(
                        "Save",
                        style: TextStyle(fontSize: 20),
                      ),
                      onPressed: () {
                        _userRepo.updateMyGallery(filePath,
                            comment: _textController.text);
                        Get.back();
                      }),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}
