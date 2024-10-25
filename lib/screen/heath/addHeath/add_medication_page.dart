
import 'package:dog_datting_client/db/Animal.dart';
import 'package:dog_datting_client/db/heath/Medication.dart';
import 'package:dog_datting_client/db/heath/PerType.dart';
import 'package:dog_datting_client/repo/animel_repo.dart';
import 'package:dog_datting_client/screen/shared/select_file_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:get_it/get_it.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class AddMedicationPage extends StatelessWidget {
  final Animal animal;

  AddMedicationPage(this.animal, {super.key});

  final _animalRepo = GetIt.I.get<AnimalRepo>();

  final _nameController = TextEditingController();
  final _amountController = TextEditingController(text: "1");
  final _noteController = TextEditingController();
  final _dosageController = TextEditingController();
  final _birthController = TextEditingController();
  final _type = PerType.Day.obs;
  List<int> d = [1, 2, 3, 4, 5, 6, 7];
  final _oneTime = true.obs;
  final _reminder = true.obs;
  final duration = 3.obs;
  final times = 3.obs;

  var _dateTime = DateTime.now();

  final RxList<String> _filePaths = (<String>[]).obs;
  final RxList<TimeOfDay> _timeOfDays = (<TimeOfDay>[
    TimeOfDay(hour: DateTime.now().hour, minute: DateTime.now().minute)
  ]).obs;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Add medication".tr),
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
                      labelText: 'Medication_name'.tr,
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
                      labelText: 'Frequency'.tr,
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
                                labelText:
                                    "first_intake_on".tr //label text of field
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
                                      Text("Serveral_time".tr),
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
                                                ? "Turn_off_reminder"
                                                : "Turn_on_reminder",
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
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        SizedBox(
                                          width: 120,
                                          child: DropdownButtonFormField<int>(
                                            decoration: const InputDecoration(),
                                            value: duration.value,
                                            items: d
                                                .map((e) =>
                                                    DropdownMenuItem<int>(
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
                                          child:
                                              DropdownButtonFormField<PerType>(
                                            decoration: const InputDecoration(),
                                            value: _type.value,
                                            items: PerType.values
                                                .map((e) =>
                                                    DropdownMenuItem<PerType>(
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
                                    Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.end,
                                      children: [
                                        Text("for".tr),
                                        SizedBox(
                                          width: 6,
                                        ),
                                        SizedBox(
                                          width: 30,
                                          child: TextField(
                                            keyboardType: TextInputType.number,
                                            controller: _amountController,
                                            decoration: const InputDecoration(
                                                hintText: "1"),
                                          ),
                                        ),
                                        SizedBox(
                                          width: 5,
                                        ),
                                        Text(_type.value.name.toLowerCase() +
                                            "ly"),
                                      ],
                                    ),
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
                      labelText: 'Dosage'.tr,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10.0),
                      ),
                    ),
                    child: TextField(
                      controller: _dosageController,
                      decoration: const InputDecoration(),
                    ),
                  ),
                  const SizedBox(
                    height: 50,
                  ),
                  InputDecorator(
                    decoration: InputDecoration(
                      labelText: 'Note'.tr,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10.0),
                      ),
                    ),
                    child: TextField(
                      controller: _noteController,
                      decoration: const InputDecoration(),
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
                    "Add_medication".tr,
                    style: const TextStyle(fontSize: 20),
                  ),
                  onPressed: () async {
                    Medication medication = Medication(
                      animalUid: animal.uid,
                      initTime: _dateTime.millisecondsSinceEpoch,
                      fileUuids: _filePaths,
                      dosage: _dosageController.text,
                      reminder: _reminder.value,
                      note: _noteController.text,
                      id: 0,
                      delay: int.parse(_amountController.text),
                      uid: animal.uid +
                          DateTime.now().millisecondsSinceEpoch.toString(),
                      medicine: _nameController.text,
                    );
                    await _animalRepo.addMedication(medication);
                    Get.back();
                  },
                )),
          ),
        ],
      ),
    );
  }
}
