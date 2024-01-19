import 'dart:io';

import 'package:dog_datting_client/db/Animal.dart';
import 'package:dog_datting_client/db/heath/PerType.dart';
import 'package:dog_datting_client/db/heath/TickProtection.dart';
import 'package:dog_datting_client/repo/animel_repo.dart';
import 'package:flutter/material.dart';

import 'package:dog_datting_client/utils/selecImageButtomSheet.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';
import 'package:get_it/get_it.dart';
import 'package:get/get.dart';

class AddTickProtectionPage extends StatelessWidget {
  final Animal animal;

  AddTickProtectionPage(this.animal, {super.key});

  List<int> d = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12];
  final _animalRepo = GetIt.I.get<AnimalRepo>();
  final duration = 3.obs;
  final _nameController = TextEditingController();
  final _amountController = TextEditingController(text: "1");
  final _noteController = TextEditingController();
  final _birthController = TextEditingController();
  final _type = PerType.WEEK.obs;
  final _oneTime = true.obs;
  final _reminder = true.obs;

  var _dateTime = DateTime.now();

  final RxList<String> _filePaths = (<String>[]).obs;
  final RxList<TimeOfDay> _timeOfDays = (<TimeOfDay>[
    TimeOfDay(hour: DateTime.now().hour, minute: DateTime.now().minute)
  ]).obs;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Add_tick_protection".tr),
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
                      labelText: 'preparation'.tr,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10.0),
                      ),
                    ),
                    child: TextField(
                      controller: _nameController,
                      decoration: const InputDecoration(hintText: ""),
                    ),
                  ),
                  const SizedBox(
                    height: 23,
                  ),
                  InputDecorator(
                      decoration: InputDecoration(
                        labelText: 'Duration_of_effect'.tr,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10.0),
                        ),
                      ),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              SizedBox(
                                width: 120,
                                child: DropdownButtonFormField<int>(
                                  decoration: const InputDecoration(),
                                  value: duration.value,
                                  items: d
                                      .map((e) => DropdownMenuItem<int>(
                                            value: e,
                                            child: Text(e.toString()),
                                          ))
                                      .toList(),
                                  onChanged: (value) {
                                    duration.update((val) {
                                      duration.value = value!;
                                    });
                                  },
                                ),
                              ),
                              SizedBox(
                                width: 150,
                                child: DropdownButtonFormField<PerType>(
                                  decoration: const InputDecoration(),
                                  value: _type.value,
                                  items: PerType.values
                                      .map((e) => DropdownMenuItem<PerType>(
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
                            ],
                          ),
                          const SizedBox(
                            height: 16,
                          ),
                          Obx(
                            () => ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  backgroundColor: Colors.white,
                                  side: const BorderSide(color: Colors.black)),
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
                                    style: const TextStyle(color: Colors.black),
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
                          ),
                        ],
                      )),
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
                    "Add_tick_protection".tr,
                    style: TextStyle(fontSize: 20),
                  ),
                  onPressed: () async {
                    TickProtection t = TickProtection(
                      animalUid: animal.uid,
                      initTime: _dateTime.millisecondsSinceEpoch,
                      fileUuids: _filePaths.value,
                      reminder: _reminder.value,
                      note: _noteController.text,
                      preparation: _nameController.text,
                      uid: '',
                    );
                    await _animalRepo.addTickProtection(t);
                    Get.back();
                  },
                )),
          ),
        ],
      ),
    );
  }
}
