import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:file_picker/file_picker.dart';
import 'package:image_picker/image_picker.dart';

void showSelectImageBottomSheet(Function(String) onSelected) {
  Get.bottomSheet(Container(
    color: Colors.white,
    child: Padding(
      padding: const EdgeInsets.symmetric(vertical: 30),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          TextButton(
              onPressed: () {
                _handelAttachImage(1, onSelected);
              },
              child: const Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(CupertinoIcons.camera, size: 25),
                  Text(
                    "open camera",
                    style: TextStyle(color: Colors.black),
                  )
                ],
              )),
          TextButton(
              onPressed: () {
                _handelAttachImage(
                  0,
                  onSelected,
                );
              },
              child: const Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.image,
                    size: 25,
                  ),
                  Text(
                    "open gallery",
                    style: TextStyle(color: Colors.black),
                  )
                ],
              ))
        ],
      ),
    ),
  ));
}

void _handelAttachImage(
  int key,
  Function(String) onSelected,
) async {
  if (key == 0) {
    FilePickerResult? result =
        await FilePicker.platform.pickFiles(allowMultiple: false);

    if (result != null && result.files.isNotEmpty) {
      String path = result.files.first.path!;
      onSelected(path);
      Get.back();
    }
  } else if (key == 1) {
    var res = await ImagePicker().pickImage(source: ImageSource.camera);
    if (res != null) {
      onSelected(res.path);
      Get.back();
    }
  }
}
