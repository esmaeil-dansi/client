import 'dart:io';

import 'package:dog_datting_client/db/Animal.dart';
import 'package:dog_datting_client/db/AnimalSex.dart';
import 'package:dog_datting_client/db/AnimalType.dart';
import 'package:dog_datting_client/repo/UserRepo.dart';
import 'package:dog_datting_client/screen/animalBreedSelectionPage.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class NewAnimalSecondPage extends StatelessWidget {
  final Animal animal;
  final Function onSubmit;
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

  String size = "";

  NewAnimalSecondPage(
      {required this.animal, required this.onSubmit, super.key});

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
          backgroundImage: Image.file(File(animal.avatarId)).image,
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
                            return "select one";
                          }
                        },
                        decoration: InputDecoration(
                          labelText: "group",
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
                            animal.type = _type.value;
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
                      labelText: "breed",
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
                            animal.breed = b;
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
                        labelText: 'Date of birth',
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
                            decoration: const InputDecoration(
                                icon: Icon(CupertinoIcons.calendar),
                                //icon of text field
                                labelText:
                                    "Select birth date" //label text of field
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
                                animal.birthDay =
                                    pickedDate.millisecondsSinceEpoch;
                                print(animal.birthDay);
                                _birthController.text =
                                    DateFormat('yyyy-MM-dd').format(pickedDate);

                              }
                            },
                          )),
                          Padding(
                            padding: const EdgeInsets.only(top: 17),
                            child: Row(
                              children: [
                                const Text("Lose"),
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
                                const Text("Already passed away"),
                                Obx(() => Checkbox(
                                    value: _passed.value,
                                    onChanged: (v) => _passed.update((val) {
                                          _passed.value = !_passed.value;
                                          animal.passed = _passed.value;
                                        })))
                              ],
                            ),
                          ),
                          Obx(() => _passed.value
                              ? Center(
                                  child: TextField(
                                  controller: _deathController,
                                  //editing controller of this TextField
                                  decoration: const InputDecoration(
                                      icon: Icon(CupertinoIcons.calendar),
                                      //icon of text field
                                      labelText:
                                          "Select Death date" //label text of field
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
                                      animal.death =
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
                        labelText: 'Sex',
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
                                                  animal.sex = _sex.value;
                                                }))
                                      ],
                                    ),
                                  ),
                                )
                            ],
                          ),
                          Row(
                            children: [
                              const Text("Neutered"),
                              Obx(() => Checkbox(
                                  value: _neutered.value,
                                  onChanged: (v) => _neutered.update((val) {
                                        animal.neutered = !_neutered.value;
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
                  child: const Text(
                    "submit",
                    style: TextStyle(fontSize: 20),
                  ),
                  onPressed: () {
                    if (_key.currentState?.validate() ?? false) {
                      _userRepo.addNewAnimal(animal);
                      Get.back();
                      onSubmit();
                    }
                  },
                )),
          ),
        ],
      ),
    );
  }
}
