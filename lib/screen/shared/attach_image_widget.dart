import 'dart:io';

import 'package:dog_datting_client/utils/selecImageButtomSheet.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AttachImageWidget extends StatelessWidget {
  bool multi;

  Function(List<String>) onAttach;

  final _selectedFilePaths = <String>[].obs;

  AttachImageWidget({super.key, required this.onAttach, this.multi = false});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 40),
      child: SizedBox(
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
                    showSelectImageBottomSheet((_) {
                      _selectedFilePaths.addAll(_);
                      onAttach(_);
                    }, multi: multi);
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
            Obx(
              () => _selectedFilePaths.isNotEmpty
                  ? Expanded(
                      child: ListView.builder(
                          itemCount: _selectedFilePaths.length,
                          scrollDirection: Axis.horizontal,
                          itemBuilder: (c, index) {
                            return Stack(
                              children: [
                                Padding(
                                  padding: const EdgeInsets.all(5),
                                  child: GestureDetector(
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(4.0),
                                      child: Image(
                                        image: Image.file(
                                                File(_selectedFilePaths[index]))
                                            .image,
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                    onTap: () {
                                      Get.to(() => Scaffold(
                                            appBar: AppBar(),
                                            body: Padding(
                                              padding:
                                                  const EdgeInsets.all(8.0),
                                              child: Image(
                                                image: Image.file(File(
                                                        _selectedFilePaths[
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
                                    width: 30,
                                    height: 30,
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
                                        _selectedFilePaths.removeAt(index);
                                        onAttach(_selectedFilePaths);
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
                      child:
                          Center(child: Text("not_have_image_to_your_post".tr)),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
