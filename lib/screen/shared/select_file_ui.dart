import 'dart:io';

import 'package:dog_datting_client/screen/shared/file_ui.dart';
import 'package:dog_datting_client/utils/selecImageButtomSheet.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SelectFileUi extends StatelessWidget {
  final RxList<String> filePaths;

  const SelectFileUi(this.filePaths, {super.key});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.bottomCenter,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          const Divider(),
          SizedBox(
            height: 120,
            child: Row(
              children: [
                Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(50),
                      color: Colors.black12),
                  child: IconButton(
                      onPressed: () {
                        showSelectImageBottomSheet(
                          (_) {
                            filePaths.addAll(_);
                          },
                          multi: false,
                        );
                      },
                      icon: const Center(
                        child: Icon(
                          Icons.add_a_photo_outlined,
                          size: 25,
                        ),
                      )),
                ),
                const SizedBox(
                  width: 20,
                ),
                Obx(() => Container(
                      child: filePaths.isNotEmpty
                          ? Expanded(
                              child: ListView.builder(
                                  itemCount: filePaths.length,
                                  scrollDirection: Axis.horizontal,
                                  itemBuilder: (c, index) {
                                    return Stack(
                                      children: [
                                        Padding(
                                          padding: const EdgeInsets.all(5),
                                          child: GestureDetector(
                                            child: ClipRRect(
                                              borderRadius:
                                                  BorderRadius.circular(4.0),
                                              child: Image(
                                                image: Image.file(
                                                        File(filePaths[index]))
                                                    .image,
                                                fit: BoxFit.cover,
                                              ),
                                            ),
                                            onTap: () {
                                              Get.to(() => Scaffold(
                                                    appBar: AppBar(),
                                                    body: Padding(
                                                      padding:
                                                          const EdgeInsets.all(
                                                              8.0),
                                                      child: filePaths[index]
                                                              .isVideo()
                                                          ? const Icon(Icons
                                                              .video_call_rounded)
                                                          : Image(
                                                              image: Image.file(File(
                                                                      filePaths[
                                                                          index]))
                                                                  .image,
                                                              fit: BoxFit.fill,
                                                            ),
                                                    ),
                                                  ));
                                            },
                                          ),
                                        ),
                                        Align(
                                          alignment: Alignment.topLeft,
                                          child: Container(
                                            width: 20,
                                            height: 20,
                                            decoration: BoxDecoration(
                                                color: Colors.white60,
                                                borderRadius:
                                                    BorderRadius.circular(50)),
                                            child: IconButton(
                                              icon: const Icon(
                                                CupertinoIcons.clear,
                                                size: 16,
                                                color: Colors.redAccent,
                                              ),
                                              onPressed: () {
                                                filePaths.removeAt(index);
                                              },
                                            ),
                                          ),
                                        ),
                                      ],
                                    );
                                  }),
                            )
                          : SizedBox(
                              height: MediaQuery.of(context).size.height / 2,
                              child: Center(child: Text("not_have_image".tr)),
                            ),
                    ))
              ],
            ),
          ),
          const Divider(),
        ],
      ),
    );
  }
}
