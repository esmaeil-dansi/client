import 'dart:io';

import 'package:dog_datting_client/db/Animal.dart';
import 'package:dog_datting_client/db/heath/Food.dart';
import 'package:dog_datting_client/db/heath/TimeOfDay.dart' as tod;
import 'package:dog_datting_client/db/heath/FoodType.dart';
import 'package:dog_datting_client/repo/animel_repo.dart';
import 'package:dog_datting_client/utils/selecImageButtomSheet.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'package:get_it/get_it.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class AddFoodPage extends StatelessWidget {
  final Animal animal;

  AddFoodPage(this.animal, {super.key});

  final _animalRepo = GetIt.I.get<AnimalRepo>();

  final _nameController = TextEditingController();
  final _amountController = TextEditingController(text: "1");
  final _noteController = TextEditingController();
  final _birthController = TextEditingController();
  final _type = FoodType.Dry_Food.obs;
  final _oneTime = true.obs;
  final _reminder = true.obs;

  var _dateTime = DateTime.now();

  final RxList<String> _filePaths = (<String>[]).obs;
  final RxList<tod.TimeOfDay> _timeOfDays = (<tod.TimeOfDay>[
    tod.TimeOfDay(hour: DateTime.now().hour, minute: DateTime.now().minute)
  ]).obs;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Add_food".tr),
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 20),
              child: Column(
                children: [
                  InputDecorator(
                    decoration: InputDecoration(
                      labelText: 'food'.tr,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10.0),
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        children: [
                          Form(
                            child: DropdownButtonFormField<FoodType>(
                              validator: (c) {
                                if (c == null) {
                                  return "select_one".tr;
                                }
                                return null;
                              },
                              decoration: InputDecoration(
                                labelText: "group".tr,
                              ),
                              items: FoodType.values
                                  .map((e) => DropdownMenuItem<FoodType>(
                                        value: e,
                                        child: Text(e.name
                                            .replaceAll("_", " ")
                                            .toLowerCase()),
                                      ))
                                  .toList(),
                              onChanged: (value) {
                                _type.update((val) {
                                  _type.value = value!;
                                });
                              },
                            ),
                          ),
                          TextField(
                            controller: _nameController,
                            decoration: InputDecoration(hintText: "name".tr),
                          )
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 23,
                  ),
                  InputDecorator(
                    decoration: InputDecoration(
                      labelText: 'Feeding_plan'.tr,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10.0),
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        children: [
                          Center(
                              child: TextField(
                            controller: _birthController,
                            decoration: InputDecoration(
                                suffix: Icon(CupertinoIcons.time),
                                //icon of text field
                                labelText: "Date".tr //label text of field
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
                                _dateTime = pickedDate;
                                if (context.mounted) {
                                  var picked = await showTimePicker(
                                    context: context,
                                    initialTime: TimeOfDay(
                                        hour: DateTime.now().hour,
                                        minute: DateTime.now().minute),
                                  );
                                  if (picked != null) {
                                    _dateTime = DateTime(
                                        pickedDate.year,
                                        pickedDate.month,
                                        pickedDate.day,
                                        picked.hour,
                                        picked.minute);
                                  }
                                  _birthController.text =
                                      DateFormat('MM/dd/yyyy, hh:mm a')
                                          .format(_dateTime);
                                }
                              }
                            },
                          )),
                          const SizedBox(
                            height: 20,
                          ),
                          Obx(
                            () => Padding(
                              padding: const EdgeInsets.only(right: 45),
                              child: Row(
                                children: [
                                  Row(
                                    children: [
                                      Text("one_time".tr),
                                      const SizedBox(
                                        width: 10,
                                      ),
                                      Radio(
                                          value: true,
                                          groupValue: _oneTime.value,
                                          onChanged: (c) {
                                            _oneTime.update((val) {
                                              _oneTime.value = !_oneTime.value;
                                            });
                                          })
                                    ],
                                  ),
                                  const SizedBox(
                                    width: 10,
                                  ),
                                  Row(
                                    children: [
                                      Text("Daily".tr),
                                      const SizedBox(
                                        width: 10,
                                      ),
                                      Radio(
                                          value: false,
                                          groupValue: _oneTime.value,
                                          onChanged: (c) {
                                            _oneTime.update((val) {
                                              _oneTime.value = !_oneTime.value;
                                            });
                                          })
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(
                            height: 16,
                          ),
                          Obx(() => _oneTime.value
                              ? const SizedBox.shrink()
                              : ListView(
                                  shrinkWrap: true,
                                )),
                          Obx(() => _oneTime.value
                              ? const SizedBox.shrink()
                              : Column(
                                  children: [
                                    ElevatedButton(
                                      style: ElevatedButton.styleFrom(
                                          shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(20),
                                          ),
                                          backgroundColor: Colors.white,
                                          side: const BorderSide(
                                              color: Colors.black)),
                                      onPressed: () {
                                        _reminder.update((val) {
                                          _reminder.value = !_reminder.value;
                                        });
                                      },
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceEvenly,
                                        children: [
                                          Text(
                                            _reminder.value
                                                ? "Turn_off_reminder".tr
                                                : "Turn_on_reminder".tr,
                                            style: const TextStyle(
                                                color: Colors.black),
                                          ),
                                          Icon(
                                            !_reminder.value
                                                ? Icons.alarm
                                                : Icons.alarm_off_sharp,
                                            color: !_reminder.value
                                                ? Colors.green
                                                : Colors.black,
                                          ),
                                        ],
                                      ),
                                    ),
                                    const SizedBox(
                                      height: 10,
                                    ),
                                    Obx(() => ListView(
                                          physics:
                                              const NeverScrollableScrollPhysics(),
                                          shrinkWrap: true,
                                          children: [
                                            for (int i = 0;
                                                i < _timeOfDays.length;
                                                i++)
                                              Row(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.center,
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [
                                                  IconButton(
                                                      onPressed: () {
                                                        _timeOfDays.removeAt(i);
                                                      },
                                                      icon: const Icon(
                                                          Icons.remove)),
                                                  Text(
                                                      "${_timeOfDays[i].hour}:${_timeOfDays[i].minute}"),
                                                  IconButton(
                                                      onPressed: () async {
                                                        var picked =
                                                            await showTimePicker(
                                                          context: context,
                                                          initialTime: TimeOfDay(
                                                              hour:
                                                                  DateTime.now()
                                                                      .hour,
                                                              minute:
                                                                  DateTime.now()
                                                                      .minute),
                                                        );
                                                        if (picked != null) {
                                                          _timeOfDays[i] =
                                                              tod.TimeOfDay(
                                                                  hour: picked
                                                                      .hour,
                                                                  minute: picked
                                                                      .minute);
                                                        }
                                                      },
                                                      icon: const Icon(
                                                          Icons.access_time))
                                                ],
                                              ),
                                            const SizedBox(
                                              height: 10,
                                            ),
                                            GestureDetector(
                                                onTap: () {
                                                  _timeOfDays.add(tod.TimeOfDay(
                                                      hour: 12, minute: 00));
                                                },
                                                child: Row(
                                                  children: [
                                                    Icon(Icons
                                                        .add_circle_outline),
                                                    SizedBox(
                                                      width: 5,
                                                    ),
                                                    Text("Add_time".tr)
                                                  ],
                                                ))
                                          ],
                                        )),
                                    const SizedBox(
                                      height: 10,
                                    ),
                                  ],
                                )),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 23,
                  ),
                  InputDecorator(
                    decoration: InputDecoration(
                      labelText: 'Feed_amount'.tr,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10.0),
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        children: [
                          TextField(
                            keyboardType: TextInputType.number,
                            controller: _amountController,
                            decoration: const InputDecoration(hintText: "1"),
                          )
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 23,
                  ),
                  InputDecorator(
                    decoration: InputDecoration(
                      labelText: 'Note'.tr,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10.0),
                      ),
                    ),
                    child: Column(
                      children: [
                        TextField(
                          controller: _noteController,
                          decoration: const InputDecoration(),
                        )
                      ],
                    ),
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  Align(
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
                                          _filePaths.addAll(_);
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
                                    child: _filePaths.isNotEmpty
                                        ? Expanded(
                                            child: ListView.builder(
                                                itemCount: _filePaths.length,
                                                scrollDirection:
                                                    Axis.horizontal,
                                                itemBuilder: (c, index) {
                                                  return Stack(
                                                    children: [
                                                      Padding(
                                                        padding:
                                                            const EdgeInsets
                                                                .all(5),
                                                        child: GestureDetector(
                                                          child: ClipRRect(
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        4.0),
                                                            child: Image(
                                                              image: Image.file(File(
                                                                      _filePaths[
                                                                          index]))
                                                                  .image,
                                                              fit: BoxFit.cover,
                                                            ),
                                                          ),
                                                          onTap: () {
                                                            Get.to(
                                                                () => Scaffold(
                                                                      appBar:
                                                                          AppBar(),
                                                                      body:
                                                                          Padding(
                                                                        padding: const EdgeInsets
                                                                            .all(
                                                                            8.0),
                                                                        child:
                                                                            Image(
                                                                          image:
                                                                              Image.file(File(_filePaths[index])).image,
                                                                          fit: BoxFit
                                                                              .fill,
                                                                        ),
                                                                      ),
                                                                    ));
                                                          },
                                                        ),
                                                      ),
                                                      Align(
                                                        alignment:
                                                            Alignment.topLeft,
                                                        child: Container(
                                                          width: 20,
                                                          height: 20,
                                                          decoration: BoxDecoration(
                                                              color: Colors
                                                                  .white60,
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          50)),
                                                          child: IconButton(
                                                            icon: const Icon(
                                                              CupertinoIcons
                                                                  .clear,
                                                              size: 16,
                                                              color: Colors
                                                                  .redAccent,
                                                            ),
                                                            onPressed: () {
                                                              _filePaths
                                                                  .removeAt(
                                                                      index);
                                                            },
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  );
                                                }),
                                          )
                                        : SizedBox(
                                            height: MediaQuery.of(context)
                                                    .size
                                                    .height /
                                                2,
                                            child: Center(
                                                child:
                                                    Text("not_have_image".tr)),
                                          ),
                                  ))
                            ],
                          ),
                        ),
                        const Divider(),
                      ],
                    ),
                  ),
                  const SizedBox(
                    height: 50,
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
                      backgroundColor: Colors.green),
                  child: Text(
                    "Add_food".tr,
                    style: TextStyle(fontSize: 20),
                  ),
                  onPressed: () async {
                    Food food = Food(
                        animalUid: animal.uid,
                        type: _type.value,
                        foodName: _nameController.text,
                        initTime: _dateTime.millisecondsSinceEpoch,
                        fileUuids: _filePaths.value,
                        reminder: _reminder.value,
                        note: _noteController.text,
                        amount: int.parse(_amountController.text),
                        uid: animal.uid +
                            DateTime.now().millisecondsSinceEpoch.toString(),
                        daily: _timeOfDays.value);
                    await _animalRepo.addFood(food);
                    Get.back();
                  },
                )),
          ),
        ],
      ),
    );
  }
}
