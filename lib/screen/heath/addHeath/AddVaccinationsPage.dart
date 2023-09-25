import 'package:dog_datting_client/db/Animal.dart';
import 'package:dog_datting_client/db/heath/Vaccinations.dart';
import 'package:flutter/material.dart';
import 'dart:io';

import 'package:dog_datting_client/dao/HeathDao.dart';


import 'package:dog_datting_client/utils/selecImageButtomSheet.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';
import 'package:get_it/get_it.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class AddVaccinationsPage extends StatelessWidget {
  final Animal animal;

  AddVaccinationsPage(this.animal);

  final _heathDao = GetIt.I.get<HeathDao>();

  final _nameController = TextEditingController();
  final _noteController = TextEditingController();
  final _initiTimrController = TextEditingController();
  final _endTimeController = TextEditingController();

  var _startTime = DateTime.now();
  var _endTime = DateTime.now();

  final RxList<String> _filePaths = (<String>[]).obs;
  final RxList<TimeOfDay> _timeOfDays = (<TimeOfDay>[
    TimeOfDay(hour: DateTime.now().hour, minute: DateTime.now().minute)
  ]).obs;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Add vaccine"),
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
                      labelText: 'vaccine',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10.0),
                      ),
                    ),
                    child: TextField(
                      controller: _nameController,
                      decoration: const InputDecoration(hintText: "name"),
                    ),
                  ),
                  const SizedBox(
                    height: 23,
                  ),
                  InputDecorator(
                      decoration: InputDecoration(
                        labelText: 'Time course',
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
                                    controller: _initiTimrController,
                                    decoration: const InputDecoration(
                                        suffix: Icon(CupertinoIcons.time),
                                        //icon of text field
                                        labelText: "start time" //label text of field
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
                                        _startTime = pickedDate;
                                        if (context.mounted) {
                                          var picked = await showTimePicker(
                                            context: context,
                                            initialTime: TimeOfDay(
                                                hour: DateTime.now().hour,
                                                minute: DateTime.now().minute),
                                          );
                                          if (picked != null) {
                                            _startTime = DateTime(
                                                pickedDate.year,
                                                pickedDate.month,
                                                pickedDate.day,
                                                picked.hour,
                                                picked.minute);
                                          }
                                          _initiTimrController.text =
                                              DateFormat('MM/dd/yyyy, hh:mm a')
                                                  .format(_startTime);
                                        }
                                      }
                                    },
                                  )),
                              const SizedBox(
                                height: 10,
                              ),
                              Center(
                                  child: TextField(
                                    controller: _endTimeController,
                                    decoration: const InputDecoration(
                                        suffix: Icon(CupertinoIcons.time),
                                        //icon of text field
                                        labelText: "end Time" //label text of field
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
                                        _endTime = pickedDate;
                                        if (context.mounted) {
                                          var picked = await showTimePicker(
                                            context: context,
                                            initialTime: TimeOfDay(
                                                hour: DateTime.now().hour,
                                                minute: DateTime.now().minute),
                                          );
                                          if (picked != null) {
                                            _endTime = DateTime(
                                                pickedDate.year,
                                                pickedDate.month,
                                                pickedDate.day,
                                                picked.hour,
                                                picked.minute);
                                          }
                                          _endTimeController.text =
                                              DateFormat('MM/dd/yyyy, hh:mm a')
                                                  .format(_endTime);
                                        }
                                      }
                                    },
                                  )),
                              const SizedBox(
                                height: 10,
                              ),
                            ],
                          ))),

                  const SizedBox(
                    height: 23,
                  ),

                  const SizedBox(
                    height: 23,
                  ),
                  InputDecorator(
                    decoration: InputDecoration(
                      labelText: 'Note',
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
                                                                        padding:
                                                                            const EdgeInsets.all(8.0),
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
                                            child: const Center(
                                                child: Text("not have image")),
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
                  child: const Text(
                    "Add vaccine",
                    style: TextStyle(fontSize: 20),
                  ),
                  onPressed: () async {
                    Vaccinations v = Vaccinations(
                      animalUid: animal.uid,
                      initTime: _startTime.millisecondsSinceEpoch,
                      fileUuids: _filePaths.value,
                      reminder: false,
                      note: _noteController.text,
                      uid: animal.uid +
                          DateTime.now().millisecondsSinceEpoch.toString(),
                      vaccine: '',
                      endTime: 0,
                    );
                    await _heathDao.saveVaccinations(v);
                    Get.back();
                  },
                )),
          ),
        ],
      ),
    );
  }
}
