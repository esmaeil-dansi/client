import 'dart:io';

import 'package:dog_datting_client/db/Animal.dart';
import 'package:dog_datting_client/repo/account_repo.dart';
import 'package:dog_datting_client/screen/profile/new_animal_second_page.dart';
import 'package:dog_datting_client/utils/selecImageButtomSheet.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:get/get.dart';

class NewAnimalFirstPage extends StatefulWidget {
  Animal? animal;

  Function(Animal)? onEdit;

  NewAnimalFirstPage({super.key, this.animal, this.onEdit});

  @override
  State<NewAnimalFirstPage> createState() => _NewAnimalFirstPageState();
}

class _NewAnimalFirstPageState extends State<NewAnimalFirstPage> {
  final _path = "".obs;

  final _nameTextController = TextEditingController();

  final _descTextController = TextEditingController();

  final _key = GlobalKey<FormState>();

  @override
  void initState() {
    if (widget.animal != null) {
      _descTextController.text = widget.animal!.description;
      _nameTextController.text = widget.animal!.name;
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.animal != null ? "Edit".tr : "New_Animal".tr),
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
                            ? GestureDetector(
                                onTap: () {
                                  showDialog(
                                      context: context,
                                      builder: (c) {
                                        return AlertDialog(
                                            content: ClipRRect(
                                          borderRadius:
                                              BorderRadius.circular(10),
                                          child: Image(
                                              width: Get.width * 0.9,
                                              height: Get.height * 0.6,
                                              image: Image.file(
                                                File(_path.value),
                                              ).image),
                                        ));
                                      });
                                },
                                child: CircleAvatar(
                                  maxRadius: 65,
                                  backgroundImage:
                                      Image.file(File(_path.value)).image,
                                ),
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
                            return "insert_a_name".tr;
                          }
                          return null;
                        },
                        controller: _nameTextController,
                        maxLines: 4,
                        minLines: 1,
                        decoration: InputDecoration(
                          labelText: "name".tr,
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
                        labelText: "Description".tr,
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
                  child: Text(
                    "Next".tr,
                    style: TextStyle(fontSize: 20),
                  ),
                  onPressed: () {
                    if (_key.currentState?.validate() ?? false) {
                      if (widget.animal != null) {
                        widget.animal!.name = _nameTextController.text;
                        widget.animal!.description = _descTextController.text;
                        if (_path.value.isNotEmpty) {
                          widget.animal!.avatarId = _path.value;
                        }
                      }
                      Get.to(() => NewAnimalSecondPage(
                            isEdit: widget.animal != null,
                            onEdit: widget.onEdit,
                            changeAvatar:
                                widget.animal != null && _path.value.isNotEmpty,
                            animal: widget.animal != null
                                ? widget.animal!
                                : Animal(
                                    uid:
                                        "${GetIt.I.get<AccountRepo>().currentUserId}_${DateTime.now().millisecondsSinceEpoch}",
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
