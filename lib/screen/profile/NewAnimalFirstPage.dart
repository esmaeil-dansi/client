import 'dart:io';

import 'package:dog_datting_client/db/Animal.dart';
import 'package:dog_datting_client/repo/AccountRepo.dart';
import 'package:dog_datting_client/screen/profile/NewAnimalSecondPage.dart';
import 'package:dog_datting_client/utils/selecImageButtomSheet.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:get/get.dart';

class NewAnimalFirstPage extends StatelessWidget {
  final _path = "".obs;
  final _nameTextController = TextEditingController();
  final _descTextController = TextEditingController();

  final _key = GlobalKey<FormState>();

  NewAnimalFirstPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // flexibleSpace: Container(
        //   decoration: BoxDecoration(
        //     gradient: LinearGradient(
        //       begin: const FractionalOffset(0.0, 0.0),
        //       end: const FractionalOffset(1.0, 1.0),
        //       colors: <Color>[
        //         Colors.deepPurple.shade400,
        //         Colors.blue,
        //       ],
        //       stops: const <double>[0.0, 1.0],
        //       tileMode: TileMode.decal,
        //     ),
        //   ),
        // ),
        title: const Text("New Animal"),
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.only(top: 10, bottom: 90),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 30, bottom: 60),
                    child: Stack(
                      children: [
                        Obx(() => _path.value.isNotEmpty
                            ? CircleAvatar(
                                maxRadius: 65,
                                backgroundImage:
                                    Image.file(File(_path.value)).image,
                              )
                            : const CircleAvatar(
                                maxRadius: 65,
                                child: Icon(Icons.panorama),
                              )),
                        Positioned(
                            bottom: 10,
                            right: 0,
                            child: Container(
                              decoration: BoxDecoration(
                                  color: Colors.blueGrey,
                                  borderRadius: BorderRadius.circular(50)),
                              child: IconButton(
                                icon: const Icon(
                                  CupertinoIcons.camera,
                                  color: Colors.white,
                                ),
                                onPressed: () {
                                  showSelectImageBottomSheet((_) {
                                    _path.update((val) {
                                      _path.value = _.first;
                                    });
                                  });
                                },
                              ),
                            )),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 8, right: 8),
                    child: Form(
                      key: _key,
                      child: TextFormField(
                        validator: (x) {
                          if (x == null || x.isEmpty) {
                            return "insert a name";
                          }
                          return null;
                        },
                        controller: _nameTextController,
                        maxLines: 4,
                        minLines: 1,
                        decoration: InputDecoration(
                          labelText: "name",
                          border: OutlineInputBorder(
                            borderSide:
                                const BorderSide(width: 3, color: Colors.red),
                            //<-- SEE HERE
                            borderRadius: BorderRadius.circular(5.0),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 8, right: 8),
                    child: TextField(
                      controller: _descTextController,
                      maxLines: 4,
                      minLines: 4,
                      decoration: InputDecoration(
                        labelText: "description",
                        border: OutlineInputBorder(
                          borderSide:
                              const BorderSide(width: 3, color: Colors.red),
                          //<-- SEE HERE
                          borderRadius: BorderRadius.circular(5.0),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Align(
              alignment: Alignment.bottomCenter,
              child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                      minimumSize: Size(MediaQuery.of(context).size.width, 55),
                      // backgroundColor: Colors.green
                  ),
                  child: const Text(
                    "Next",
                    style: TextStyle(fontSize: 20),
                  ),
                  onPressed: () {
                    if (_key.currentState?.validate() ?? false) {
                      Get.to(() => NewAnimalSecondPage(
                            animal: Animal(
                                uid: "${GetIt.I.get<AccountRepo>().currentUserId}_${DateTime.now()
                                        .millisecondsSinceEpoch}",
                                avatarId: _path.value,
                                name: _nameTextController.text,
                                description: _descTextController.text),
                            onSubmit: () {
                              Get.back();
                            },
                          ));
                    }
                  }),
            ),
          )
        ],
      ),
    );
  }
}
