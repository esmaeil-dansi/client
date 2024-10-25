import 'package:dog_datting_client/db/Animal.dart';
import 'package:dog_datting_client/db/heath/Vaccinations.dart';
import 'package:dog_datting_client/repo/animel_repo.dart';
import 'package:dog_datting_client/screen/shared/select_file_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:get_it/get_it.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class AddVaccinationsPage extends StatelessWidget {
  final Animal animal;

  AddVaccinationsPage(this.animal, {super.key});

  final _animalRepo = GetIt.I.get<AnimalRepo>();

  final _nameController = TextEditingController();
  final _noteController = TextEditingController();
  final _initTimerController = TextEditingController();
  final _endTimeController = TextEditingController();

  var _startTime = DateTime.now();
  var _endTime = DateTime.now();

  final RxList<String> _filePaths = (<String>[]).obs;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Add vaccine".tr),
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
                      labelText: 'vaccine'.tr,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10.0),
                      ),
                    ),
                    child: TextField(
                      controller: _nameController,
                      decoration: InputDecoration(hintText: "name".tr),
                    ),
                  ),
                  const SizedBox(
                    height: 23,
                  ),
                  InputDecorator(
                      decoration: InputDecoration(
                        labelText: 'Time_course'.tr,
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
                                controller: _initTimerController,
                                decoration: InputDecoration(
                                    suffix: const Icon(CupertinoIcons.time),
                                    //icon of text field
                                    labelText:
                                        "start_Time".tr //label text of field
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
                                      // var picked = await showTimePicker(
                                      //   context: context,
                                      //   initialTime: TimeOfDay(
                                      //       hour: DateTime.now().hour,
                                      //       minute: DateTime.now().minute),
                                      // );
                                      // if (picked != null) {
                                      //   _startTime = DateTime(
                                      //       pickedDate.year,
                                      //       pickedDate.month,
                                      //       pickedDate.day,
                                      //       picked.hour,
                                      //       picked.minute);
                                      // }
                                      _initTimerController.text =
                                          DateFormat('MM/dd/yyyy')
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
                                decoration: InputDecoration(
                                    suffix: Icon(CupertinoIcons.time),
                                    //icon of text field
                                    labelText:
                                        "end_Time".tr //label text of field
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
                                      // var picked = await showTimePicker(
                                      //   context: context,
                                      //   initialTime: TimeOfDay(
                                      //       hour: DateTime.now().hour,
                                      //       minute: DateTime.now().minute),
                                      // );
                                      // if (picked != null) {
                                      //   _endTime = DateTime(
                                      //       pickedDate.year,
                                      //       pickedDate.month,
                                      //       pickedDate.day,
                                      //       picked.hour,
                                      //       picked.minute);
                                      // }
                                      _endTimeController.text =
                                          DateFormat('MM/dd/yyyy')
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
                  SelectFileUi(_filePaths),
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
                    "Add_vaccine".tr,
                    style: TextStyle(fontSize: 20),
                  ),
                  onPressed: () async {
                    Vaccinations v = Vaccinations(
                      animalUid: animal.uid,
                      initTime: _startTime.millisecondsSinceEpoch,
                      fileUuids: _filePaths.value,
                      reminder: false,
                      id: 0,
                      note: _noteController.text,
                      uid: animal.uid +
                          DateTime.now().millisecondsSinceEpoch.toString(),
                      vaccine: _nameController.text,
                      endTime: _endTime.millisecondsSinceEpoch,
                    );
                    await _animalRepo.addVaccinations(v);
                    Get.back();
                  },
                )),
          ),
        ],
      ),
    );
  }
}
