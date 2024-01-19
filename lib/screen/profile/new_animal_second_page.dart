import 'dart:io';

import 'package:dog_datting_client/db/Animal.dart';
import 'package:dog_datting_client/db/AnimalSex.dart';
import 'package:dog_datting_client/db/AnimalType.dart';
import 'package:dog_datting_client/repo/user_repo.dart';
import 'package:dog_datting_client/screen/animalBreedSelectionPage.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class NewAnimalSecondPage extends StatefulWidget {
  final Animal animal;
  final Function onSubmit;
  final bool isEdit;

  const NewAnimalSecondPage(
      {required this.animal,
      required this.onSubmit,
      super.key,
      this.isEdit = false});

  @override
  State<NewAnimalSecondPage> createState() => _NewAnimalSecondPageState();
}

class _NewAnimalSecondPageState extends State<NewAnimalSecondPage> {
  final _userRepo = GetIt.I.get<UserRepo>();

  final _type = AnimalType.DOG.obs;

  final _sex = AnimalSex.MALE.obs;

  final _passed = false.obs;

  final _neutered = false.obs;

  final _lost = false.obs;

  final _birthController = TextEditingController();

  final _deathController = TextEditingController();

  final _breedController = TextEditingController();

  final _key = GlobalKey<FormState>();

  @override
  void initState() {
    if (widget.isEdit) {
      _breedController.text = widget.animal.breed;
      _birthController.text = DateFormat('yyyy-MM-dd')
          .format(DateTime.fromMillisecondsSinceEpoch(widget.animal.birthDay));
      _lost.update((val) {
        _lost.value = widget.animal.lose;
      });

      _neutered.update((val) {
        _neutered.value = widget.animal.neutered;
      });

      _type.update((val) {
        _type.value = widget.animal.type;
      });

      _sex.update((val) {
        _sex.value = widget.animal.sex;
      });
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // flexibleSpace: Container(
        //   decoration:  BoxDecoration(
        //     gradient: LinearGradient(
        //       begin: const FractionalOffset(0.0, 0.0),
        //       end: FractionalOffset(1.0, 1.0),
        //       colors: <Color>[
        //         Colors.deepPurple.shade400,
        //         Colors.blue,
        //       ],
        //       stops: <double>[0.0, 1.0],
        //       tileMode: TileMode.decal,
        //     ),
        //   ),
        // ),
        title: CircleAvatar(
          backgroundImage: Image.file(File(widget.animal.avatarId)).image,
        ),
      ),
      body: Stack(
        children: [
          Padding(
            padding:
                const EdgeInsets.only(top: 20, bottom: 20, left: 10, right: 10),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    child: Form(
                      key: _key,
                      child: DropdownButtonFormField<AnimalType>(
                        validator: (c) {
                          if (c == null) {
                            return "select_one".tr;
                          }
                        },
                        decoration: InputDecoration(
                          labelText: "group".tr,
                          border: OutlineInputBorder(
                            borderSide:
                                const BorderSide(width: 3, color: Colors.red),
                            //<-- SEE HERE
                            borderRadius: BorderRadius.circular(10.0),
                          ),
                        ),
                        items: AnimalType.values
                            .map((e) => DropdownMenuItem<AnimalType>(
                                  value: e,
                                  child: Text(e.name.toLowerCase()),
                                ))
                            .toList(),
                        onChanged: (value) {
                          _type.update((val) {
                            _type.value = value!;
                            widget.animal.type = _type.value;
                          });
                        },
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  TextFormField(
                    controller: _breedController,
                    readOnly: true,
                    focusNode: FocusNode(canRequestFocus: false),
                    decoration: InputDecoration(
                      labelText: "Breed".tr,
                      suffixIcon: const Icon(Icons.arrow_drop_down),
                      border: OutlineInputBorder(
                        borderSide:
                            const BorderSide(width: 3, color: Colors.red),
                        //<-- SEE HERE
                        borderRadius: BorderRadius.circular(5.0),
                      ),
                    ),
                    onTap: () {
                      Get.to(AnimalBreedSelectionPage(
                          onSelected: (b) {
                            _breedController.text = b;
                            widget.animal.breed = b;
                          },
                          animalType: _type.value));
                    },
                  ),
                  // Padding(
                  //   padding: const EdgeInsets.symmetric(vertical: 20),
                  //   child: DropdownButtonFormField<String>(
                  //     decoration: InputDecoration(
                  //       labelText: "size",
                  //       border: OutlineInputBorder(
                  //         borderSide:
                  //             const BorderSide(width: 3, color: Colors.red),
                  //         //<-- SEE HERE
                  //         borderRadius: BorderRadius.circular(10.0),
                  //       ),
                  //     ),
                  //     items: AnimalType.values
                  //         .map((e) => DropdownMenuItem<String>(
                  //               value: e.name,
                  //               child: Text(e.name.toLowerCase()),
                  //             ))
                  //         .toList(),
                  //     onChanged: (value) {
                  //       // _breed = value ?? "";
                  //     },
                  //   ),
                  // ),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 30),
                    child: InputDecorator(
                      decoration: InputDecoration(
                        labelText: 'Date of birth'.tr,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10.0),
                        ),
                      ),
                      child: Column(
                        children: [
                          Center(
                              child: TextField(
                            controller: _birthController,
                            //editing controller of this TextField
                            decoration: InputDecoration(
                                icon: Icon(CupertinoIcons.calendar),
                                //icon of text field
                                labelText:
                                    "Select_birth_date".tr //label text of field
                                ),
                            readOnly: true,
                            //set it true, so that user will not able to edit text
                            onTap: () async {
                              DateTime? pickedDate = await showDatePicker(
                                  context: context,
                                  initialDate: DateTime.now(),
                                  firstDate: DateTime(1950),
                                  //DateTime.now() - not to allow to choose before today.
                                  lastDate: DateTime(2100));

                              if (pickedDate != null) {
                                widget.animal.birthDay =
                                    pickedDate.millisecondsSinceEpoch;
                                print(widget.animal.birthDay);
                                _birthController.text =
                                    DateFormat('yyyy-MM-dd').format(pickedDate);
                              }
                            },
                          )),
                          Padding(
                            padding: const EdgeInsets.only(top: 17),
                            child: Row(
                              children: [
                                Text("Lose".tr),
                                Obx(() => Checkbox(
                                    value: _lost.value,
                                    onChanged: (v) => _lost.update((val) {
                                          // animal.neutered = !_neutered.value;
                                          _lost.value = !_lost.value;
                                        })))
                              ],
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(top: 1),
                            child: Row(
                              children: [
                                Text("Already_passed_away".tr),
                                Obx(() => Checkbox(
                                    value: _passed.value,
                                    onChanged: (v) => _passed.update((val) {
                                          _passed.value = !_passed.value;
                                          widget.animal.passed = _passed.value;
                                        })))
                              ],
                            ),
                          ),
                          Obx(() => _passed.value
                              ? Center(
                                  child: TextField(
                                  controller: _deathController,
                                  //editing controller of this TextField
                                  decoration:  InputDecoration(
                                      icon: Icon(CupertinoIcons.calendar),
                                      //icon of text field
                                      labelText:
                                          "Select_Death_date".tr //label text of field
                                      ),
                                  readOnly: true,
                                  //set it true, so that user will not able to edit text
                                  onTap: () async {
                                    DateTime? pickedDate = await showDatePicker(
                                        context: context,
                                        initialEntryMode:
                                            DatePickerEntryMode.calendar,
                                        initialDate: DateTime.now(),
                                        firstDate: DateTime(1950),
                                        //DateTime.now() - not to allow to choose before today.
                                        lastDate: DateTime(2100));

                                    if (pickedDate != null) {
                                      _deathController.text =
                                          DateFormat('yyyy-MM-dd')
                                              .format(pickedDate);
                                      widget.animal.death =
                                          pickedDate.millisecondsSinceEpoch;
                                    }
                                  },
                                ))
                              : const SizedBox.shrink())
                        ],
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 30),
                    child: InputDecorator(
                      decoration: InputDecoration(
                        labelText: 'Sex'.tr,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10.0),
                        ),
                      ),
                      child: Column(
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              for (AnimalSex sex in AnimalSex.values)
                                Obx(
                                  () => Padding(
                                    padding: const EdgeInsets.only(right: 45),
                                    child: Row(
                                      children: [
                                        Text(sex.name),
                                        const SizedBox(
                                          width: 10,
                                        ),
                                        Radio(
                                            value: sex,
                                            groupValue: _sex.value,
                                            onChanged: (c) =>
                                                _sex.update((val) {
                                                  _sex.value = c!;
                                                  widget.animal.sex =
                                                      _sex.value;
                                                }))
                                      ],
                                    ),
                                  ),
                                )
                            ],
                          ),
                          Row(
                            children: [
                               Text("Neutered".tr),
                              Obx(() => Checkbox(
                                  value: _neutered.value,
                                  onChanged: (v) => _neutered.update((val) {
                                        widget.animal.neutered =
                                            !_neutered.value;
                                        _neutered.value = !_neutered.value;
                                      })))
                            ],
                          ),
                        ],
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
                    widget.isEdit ? "Edit".tr : "submit".tr,
                    style: TextStyle(fontSize: 20),
                  ),
                  onPressed: () {
                    if (_key.currentState?.validate() ?? false) {
                      if (widget.isEdit) {
                        _userRepo.editAnimal(widget.animal);
                      } else {
                        _userRepo.addNewAnimal(widget.animal);
                      }

                      Get.back();
                      widget.onSubmit();
                    }
                  },
                )),
          ),
        ],
      ),
    );
  }
}
