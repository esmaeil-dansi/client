import 'package:dog_datting_client/screen/shared/file_ui.dart';
import 'package:dog_datting_client/screen/shared/image_uI.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_image_slideshow/flutter_image_slideshow.dart';
import 'package:get/get.dart';

class HeathImageView extends StatelessWidget {
  List<String> fileUuids;
  String note;

  HeathImageView(this.fileUuids, this.note, {super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Get.theme.colorScheme.background,
        border: Border.all(color: Colors.black),
        borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(15), topRight: Radius.circular(15)),
      ),
      child: Column(
        children: [
          InputDecorator(
              decoration: InputDecoration(labelText: "note".tr),
              child: Text(
                note,
                style: const TextStyle(),
              )),
          const SizedBox(
            height: 20,
          ),
          if (fileUuids.isNotEmpty)
            ImageSlideshow(
              autoPlayInterval: 2000,
              isLoop: true,
              children: fileUuids
                  .map((e) => Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: FileUi(
                          e,
                          defaultIcon: Icons.add_chart_sharp,
                        ),
                      ))
                  .toList(),
            ),
        ],
      ),
    );
  }
}
