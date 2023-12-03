import 'dart:io';

import 'package:dog_datting_client/dao/DoctorDao.dart';
import 'package:dog_datting_client/db/Doctor.dart';
import 'package:dog_datting_client/db/Location.dart';
import 'package:dog_datting_client/db/PostType.dart';
import 'package:dog_datting_client/models/GermanCity.dart';
import 'package:dog_datting_client/repo/account_repo.dart';
import 'package:dog_datting_client/screen/shared/AttachLocationWidget.dart';
import 'package:dog_datting_client/screen/stateSelectionPage.dart';
import 'package:dog_datting_client/services/doctorService.dart';
import 'package:dog_datting_client/utils/selecImageButtomSheet.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:get/get.dart';
import 'package:get/get.dart' as r;
import 'package:latlong2/latlong.dart';

class NewDoctorPage extends StatefulWidget {
  const NewDoctorPage({super.key});

  @override
  State<NewDoctorPage> createState() => _NewDoctorPageState();
}

class _NewDoctorPageState extends State<NewDoctorPage> {
  final _selectedFilePaths = "".obs;
  final r.Rx<LatLng> _location = const LatLng(0, 0).obs;
  final _accountRepo = GetIt.I.get<AccountRepo>();
  final _doctorService = GetIt.I.get<DoctorService>();
  final _doctorDao = GetIt.I.get<DoctorDao>();
  final TextEditingController _locationController = TextEditingController();
  final _textController = TextEditingController();
  final _nameTextController = TextEditingController();
  final _locationInfoController = TextEditingController();
  Coords? coords;

  PostType postType = PostType.SALE;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("New_doctor".tr),
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            child: Padding(
              padding:
                  const EdgeInsets.only(top: 10, bottom: 70, left: 8, right: 8),
              child: Column(
                children: [
                  Center(
                      child: r.Obx(() => _selectedFilePaths.isNotEmpty
                          ? CircleAvatar(
                              maxRadius: 65,
                              backgroundImage:
                                  Image.file(File(_selectedFilePaths.value))
                                      .image,
                            )
                          : CircleAvatar(
                              maxRadius: 65,
                              backgroundColor: Colors.blueGrey,
                              child: Center(
                                child: IconButton(
                                  onPressed: () async {
                                    showSelectImageBottomSheet((p0) =>
                                        _selectedFilePaths..value = p0.first);
                                  },
                                  icon: const Icon(
                                    Icons.add_a_photo_outlined,
                                    size: 30,
                                  ),
                                ),
                              ),
                            ))),
                  const SizedBox(
                    height: 20,
                  ),
                  InputDecorator(
                    decoration: InputDecoration(
                      labelText: 'info'.tr,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10.0),
                      ),
                    ),
                    child: Column(
                      children: [
                        TextField(
                          controller: _nameTextController,
                          decoration: InputDecoration(
                            labelText: "name".tr,
                            border: OutlineInputBorder(
                              borderSide:
                                  const BorderSide(width: 3, color: Colors.red),
                              //<-- SEE HERE
                              borderRadius: BorderRadius.circular(5.0),
                            ),
                            // prefixIcon: const Icon(Icons.),
                          ),
                        ),
                        const SizedBox(
                          height: 20,
                        ),
                        TextField(
                          minLines: 1,
                          maxLines: 5,
                          maxLength: 500,
                          controller: _textController,
                          decoration: InputDecoration(
                            labelText: "description".tr,
                            border: OutlineInputBorder(
                              borderSide:
                                  const BorderSide(width: 3, color: Colors.red),
                              //<-- SEE HERE
                              borderRadius: BorderRadius.circular(5.0),
                            ),
                            // prefixIcon: const Icon(Icons.),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  InputDecorator(
                    decoration: InputDecoration(
                      labelText: 'location'.tr,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10.0),
                      ),
                    ),
                    child: Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(left: 8, right: 8),
                          child: TextFormField(
                            controller: _locationController,
                            readOnly: true,
                            focusNode: FocusNode(canRequestFocus: false),
                            decoration: InputDecoration(
                              hintText: "location".tr,
                              suffixIcon: const Icon(Icons.arrow_drop_down),
                            ),
                            onTap: () {
                              Get.to(
                                  () => StateSelectionPage(
                                        onSelected: (_) {
                                          coords = _.coords;
                                          _locationController.text =
                                              "${_.state}-${_.name}";
                                        },
                                      ),
                                  transition: Transition.size);
                            },
                          ),
                        ),
                        const SizedBox(
                          height: 7,
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: TextField(
                            controller: _locationInfoController,
                            decoration: InputDecoration(
                              hintText: "location_details".tr,
                            ),
                          ),
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                        AttachLocationWidget(location: _location),
                        const SizedBox(
                          height: 7,
                        ),
                      ],
                    ),
                  )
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
                    ),
                    child: Text(
                      "submit".tr,
                      style: const TextStyle(fontSize: 20),
                    ),
                    onPressed: () async {
                      Doctor doctor = Doctor(
                          rate: 0,
                          location:
                              Location(lat: coords!.lat, lon: coords!.lon),
                          description: _textController.text,
                          ownerId: _accountRepo.currentUserId,
                          avatarInfo: _selectedFilePaths.value,
                          locationDetails: _locationInfoController.text,
                          locationInfo: Location(
                              lat: _location.value.latitude,
                              lon: _location.value.longitude),
                          name: _nameTextController.text);
                      var res = await _doctorService.postNewDoctor(doctor);

                      if (res != null) {
                        _doctorDao.save(res);
                        Get.back();
                      }
                    })),
          ),
        ],
      ),
    );
  }
}
