import 'dart:io';

import 'package:dog_datting_client/utils/selecImageButtomSheet.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AttachFileWidget extends StatefulWidget {
  bool multi;

  Function(List<String>) onAttach;


  AttachFileWidget({super.key, required this.onAttach, this.multi = false});

  @override
  State<AttachFileWidget> createState() => _AttachFileWidgetState();
}

class _AttachFileWidgetState extends State<AttachFileWidget> {
  final _selectedFilePaths = <String>[].obs;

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
                      widget.onAttach(_);
                    }, multi: widget.multi);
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
                                  child: Padding(
                                    padding: const EdgeInsets.all(4.0),
                                    child: Container(
                                      width: 20,
                                      height: 20,
                                      decoration: BoxDecoration(
                                          color: Colors.black38,
                                          borderRadius:
                                              BorderRadius.circular(50)),
                                      child: GestureDetector(
                                        child: const Icon(
                                          CupertinoIcons.clear,
                                          size: 16,
                                          color: Colors.redAccent,
                                        ),
                                        onTap: () {
                                          _selectedFilePaths.removeAt(index);
                                          widget.onAttach(_selectedFilePaths);
                                        },
                                      ),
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
