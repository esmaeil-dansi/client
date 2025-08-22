import 'dart:io';

import 'package:dog_datting_client/db/Doctor.dart';
import 'package:dog_datting_client/db/Location.dart';
import 'package:dog_datting_client/repo/account_repo.dart';
import 'package:dog_datting_client/screen/shared/attach_location_widget.dart';
import 'package:dog_datting_client/screen/shared/res.dart';
import 'package:dog_datting_client/services/doctor_service.dart';
import 'package:dog_datting_client/services/location_service.dart';
import 'package:dog_datting_client/utils/selecImageButtomSheet.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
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
  final _accountRepo = GetIt.I.get<AccountRepo>();
  final _doctorService = GetIt.I.get<DoctorService>();
  final _textController = TextEditingController();
  final _nameTextController = TextEditingController();
  final _locationInfoController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  var _location = LatLng(0, 0).obs;
  final _formKey = GlobalKey<FormState>();
  var _locationService = GetIt.I.get<LocationService>();

  @override
  void initState() {
    super.initState();
    init();
  }

  init() async {
    _locationInfoController.addListener(() async {
      var t = _locationInfoController.text;
      if (t.isNotEmpty && t.length > 6) {
        var l = await _locationService.getLocationFromAddress(t);
        if (l != null) {
          _location.value = LatLng(l.latitude, l.longitude);
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("New_doctor".tr),
      ),
      body: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.all(13.0),
            child: Container(
              decoration: BoxDecoration(
                  border: Border.all(color: Get.theme.primaryColor),
                  borderRadius: BorderRadius.circular(20)),
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.only(
                      top: 10, bottom: 70, left: 8, right: 8),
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
                                            _selectedFilePaths
                                              ..value = p0.first);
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
                                  borderSide: const BorderSide(
                                      width: 3, color: Colors.red),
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
                              controller: _emailController,
                              keyboardType: TextInputType.text,
                              decoration: InputDecoration(
                                labelText: "owner email".tr,
                                border: OutlineInputBorder(
                                  borderSide: const BorderSide(
                                      width: 3, color: Colors.red),
                                  //<-- SEE HERE
                                  borderRadius: BorderRadius.circular(5.0),
                                ),
                                // prefixIcon: const Icon(Icons.),
                              ),
                            ),
                            const SizedBox(
                              height: 20,
                            ),
                            Form(
                              key: _formKey,
                              child: TextFormField(
                                validator: (c) {
                                  if (c == null || c.isEmpty) {
                                    return "insert phone";
                                  }
                                  return null;
                                },
                                controller: _phoneController,
                                keyboardType: TextInputType.phone,
                                decoration: InputDecoration(
                                  labelText: "phone".tr,
                                  suffix: Icon(Icons.phone),
                                  border: OutlineInputBorder(
                                    borderSide: const BorderSide(
                                        width: 3, color: Colors.red),
                                    //<-- SEE HERE
                                    borderRadius: BorderRadius.circular(5.0),
                                  ),
                                  // prefixIcon: const Icon(Icons.),
                                ),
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
                                  borderSide: const BorderSide(
                                      width: 3, color: Colors.red),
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
                      Obx(
                        () => SelectLocation(
                          locationInfoController: _locationInfoController,
                          showDetails: true,
                          latLng: _location.value,
                          onSelected: (_) => _location.value = _,
                        ),
                      ),
                    ],
                  ),
                ),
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
                      if (_formKey.currentState?.validate() ?? false) {
                        Doctor doctor = Doctor(
                            rate: 0,
                            phoneNumber: _phoneController.text,
                            location: Location(
                                lat: _location.value.latitude,
                                lon: _location.value.longitude),
                            description: _textController.text,
                            ownerId: _accountRepo.currentUserId,
                            avatarInfo: _selectedFilePaths.value,
                            locationDetails: _locationInfoController.text,
                            name: _nameTextController.text);
                        var res = await _doctorService.createNewDoctor(
                            doctor, _emailController.text);

                        if (res == ResultStatus.ADMIN_APPROVAL) {
                          Fluttertoast.showToast(
                              msg: "After approval, it will be published",
                              toastLength: Toast.LENGTH_SHORT,
                              gravity: ToastGravity.CENTER,
                              timeInSecForIosWeb: 1,
                              backgroundColor: Colors.blueAccent,
                              textColor: Colors.white,
                              fontSize: 16.0);
                          Get.back();
                        } else if (res == ResultStatus.SUCCESS) {
                          Fluttertoast.showToast(
                              msg: "Success",
                              toastLength: Toast.LENGTH_SHORT,
                              gravity: ToastGravity.CENTER,
                              timeInSecForIosWeb: 1,
                              backgroundColor: Colors.blueAccent,
                              textColor: Colors.white,
                              fontSize: 16.0);
                          Get.back();
                        } else {
                          Fluttertoast.showToast(
                              msg: "error ! please try later",
                              toastLength: Toast.LENGTH_SHORT,
                              gravity: ToastGravity.CENTER,
                              timeInSecForIosWeb: 1,
                              backgroundColor: Colors.blueAccent,
                              textColor: Colors.red,
                              fontSize: 16.0);
                        }
                      }
                    })),
          ),
        ],
      ),
    );
  }
}
