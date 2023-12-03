import 'dart:io';

import 'package:dog_datting_client/db/Advertising.dart';

import 'package:dog_datting_client/repo/user_repo.dart';
import 'package:dog_datting_client/utils/selecImageButtomSheet.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_it/get_it.dart';

class NewAdvertisementPage extends StatelessWidget {
  NewAdvertisementPage({super.key});

  final _titleTextController = TextEditingController();
  final _descriptionTextController = TextEditingController();

  final _path = "".obs;

  final _start = false.obs;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("New_Advertisement".tr),
      ),
      body: Stack(
        children: [
          Padding(
            padding:
                const EdgeInsets.only(top: 10, left: 8, right: 8, bottom: 100),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  TextFormField(
                    maxLines: 1,
                    controller: _titleTextController,
                    decoration: InputDecoration(
                      labelText: "title".tr,
                      // suffixIcon: const Icon(Icons.arrow_drop_down),
                      border: OutlineInputBorder(
                        borderSide:
                            const BorderSide(width: 3, color: Colors.red),
                        //<-- SEE HERE
                        borderRadius: BorderRadius.circular(5.0),
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  TextFormField(
                    maxLines: 1,
                    controller: _descriptionTextController,
                    decoration: InputDecoration(
                      labelText: "description".tr,
                      // suffixIcon: const Icon(Icons.arrow_drop_down),
                      border: OutlineInputBorder(
                        borderSide:
                            const BorderSide(width: 3, color: Colors.red),
                        //<-- SEE HERE
                        borderRadius: BorderRadius.circular(5.0),
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  InputDecorator(
                    decoration: InputDecoration(
                      labelText: 'Image'.tr,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10.0),
                      ),
                    ),
                    child: Obx(() => _path.value.isNotEmpty
                        ? Stack(
                            // alignment: Alignment.center,
                            fit: StackFit.passthrough,
                            children: [
                              LimitedBox(
                                maxHeight: 200,
                                child: ClipRRect(
                                    borderRadius: BorderRadius.circular(5),
                                    child: Image(
                                      image:
                                          Image.file(File(_path.value)).image,
                                      fit: BoxFit.fill,
                                    )),
                              ),
                              Positioned(
                                right: 10,
                                bottom: 10,
                                child: IconButton(
                                  onPressed: () {
                                    showSelectImageBottomSheet((path) => {
                                          _path.update((val) {
                                            _path.value = path.first;
                                          })
                                        });
                                  },
                                  icon: const Icon(
                                    Icons.change_circle_outlined,
                                    color: Colors.yellowAccent,
                                    size: 28,
                                  ),
                                ),
                              )
                            ],
                          )
                        : IconButton(
                            onPressed: () {
                              FocusScope.of(context).unfocus();
                              showSelectImageBottomSheet((path) => {
                                    _path.update((val) {
                                      _path.value = path.first;
                                    })
                                  });
                            },
                            icon: const Icon(Icons.add_a_photo))),
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Align(
                alignment: Alignment.bottomCenter,
                child: Obx(() => !_start.value
                    ? ElevatedButton(
                        style: ElevatedButton.styleFrom(
                            minimumSize:
                                Size(MediaQuery.of(context).size.width, 55),
                            backgroundColor: Colors.green),
                        child: Text(
                          "Send".tr,
                          style: const TextStyle(fontSize: 20),
                        ),
                        onPressed: () async {
                          _start.update((val) {
                            _start.value = true;
                          });
                          Advertising ad = Advertising(
                              title: _titleTextController.text,
                              description: _descriptionTextController.text,
                              fileUuid: _path.value);

                          await GetIt.I.get<UserRepo>().createAdvertisement(ad);
                          Get.back();
                        },
                      )
                    : ElevatedButton(
                        style: ElevatedButton.styleFrom(
                            minimumSize:
                                Size(MediaQuery.of(context).size.width, 55),
                            backgroundColor: Colors.green),
                        onPressed: null,
                        child: const CircularProgressIndicator(),
                      ))),
          ),
        ],
      ),
    );
  }
}
