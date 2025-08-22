import 'package:dog_datting_client/db/Location.dart';
import 'package:dog_datting_client/db/Place.dart';
import 'package:dog_datting_client/models/PlaceType.dart';
import 'package:dog_datting_client/repo/account_repo.dart';
import 'package:dog_datting_client/repo/place_repo.dart';
import 'package:dog_datting_client/screen/shared/attach_file_widget.dart';
import 'package:dog_datting_client/screen/shared/attach_location_widget.dart';
import 'package:dog_datting_client/screen/shared/res.dart';
import 'package:dog_datting_client/services/location_service.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:get/get.dart' as getx;
import 'package:latlong2/latlong.dart';
import 'package:get_it/get_it.dart';
import 'package:flutter/material.dart';

import 'package:fluttertoast/fluttertoast.dart';
import 'package:multi_select_flutter/dialog/multi_select_dialog_field.dart';
import 'package:multi_select_flutter/util/multi_select_item.dart';
import 'package:multi_select_flutter/util/multi_select_list_type.dart';

class NewPlacePage extends StatefulWidget {
  const NewPlacePage({super.key});

  @override
  State<NewPlacePage> createState() => _NewPlacePageState();
}

class _NewPlacePageState extends State<NewPlacePage> {
  final _selectedFilePaths = <String>[];
  final _startUploadPost = false.obs;
  final _formKey = GlobalKey<FormState>();
  var _location = const LatLng(0.0, 0.0).obs;

  final _accountRepo = GetIt.I.get<AccountRepo>();
  final _placeRepo = GetIt.I.get<PlaceRepo>();
  final TextEditingController _locationController = TextEditingController();

  final _descriptionTextController = TextEditingController();
  final _phoneTextController = TextEditingController();
  final _nameTextController = TextEditingController();
  final _emailTextController = TextEditingController();
  final _locationService = GetIt.I.get<LocationService>();
  final _type = <PlaceType>[];

  @override
  void initState() {
    init();
    super.initState();
  }

  init() async {
    _locationController.addListener(() async {
      var t = _locationController.text;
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
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text("New_Place".tr),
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
                  padding:
                      const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      TextField(
                        controller: _nameTextController,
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
                      const SizedBox(
                        height: 10,
                      ),
                      TextField(
                        maxLines: 4,
                        minLines: 2,
                        controller: _descriptionTextController,
                        maxLength: 500,
                        decoration: InputDecoration(
                          labelText: "description".tr,
                          border: OutlineInputBorder(
                            borderSide:
                                const BorderSide(width: 3, color: Colors.red),
                            //<-- SEE HERE
                            borderRadius: BorderRadius.circular(5.0),
                          ),
                        ),
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      MultiSelectDialogField<PlaceType>(
                          initialValue: [],
                          decoration: BoxDecoration(
                              border: Border.all(),
                              borderRadius: BorderRadius.circular(8)),
                          cancelText: Text("cancel".tr),
                          confirmText: Text("ok".tr),
                          buttonIcon: const Icon(Icons.arrow_drop_down),
                          buttonText: Text("Accepted".tr),
                          title: Text("Accepted".tr),
                          items: PlaceType.values
                              .map((e) =>
                                  MultiSelectItem(e, e.name.toLowerCase()))
                              .toList(),
                          listType: MultiSelectListType.CHIP,
                          onConfirm: (values) {
                            _type.clear();
                            _type.addAll(values);
                          }),
                      const SizedBox(
                        height: 10,
                      ),
                      TextField(
                        controller: _emailTextController,
                        keyboardType: TextInputType.emailAddress,
                        decoration: InputDecoration(
                          labelText: "owner email".tr,
                          hintText: 'isOptional',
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
                      Form(
                        key: _formKey,
                        child: TextFormField(
                          validator: (f) {
                            if (f == null || f.isEmpty) {
                              return "insert phone";
                            }
                          },
                          controller: _phoneTextController,
                          keyboardType: TextInputType.phone,
                          decoration: InputDecoration(
                            labelText: "phone".tr,
                            suffix: Icon(Icons.phone),
                            border: OutlineInputBorder(
                              borderSide:
                                  const BorderSide(width: 3, color: Colors.red),
                              //<-- SEE HERE
                              borderRadius: BorderRadius.circular(5.0),
                            ),
                            // prefixIcon: const Icon(Icons.),
                          ),
                        ),
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      Obx(() => SelectLocation(
                            locationInfoController: _locationController,
                            showDetails: true,
                            latLng: _location.value,
                            onSelected: (_) => _location.value = _,
                          )),
                      const Divider(),
                      AttachFileWidget(
                        onAttach: (_) {
                          _selectedFilePaths.clear();
                          _selectedFilePaths.addAll(_);
                        },
                        multi: true,
                      ),
                      const Divider(),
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
              child: SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                    style:
                        ElevatedButton.styleFrom(backgroundColor: Colors.green),
                    onPressed: () async {
                      if (_formKey.currentState?.validate() ?? false) {
                        _startUploadPost.value = true;
                        Place place = Place(
                            address: _locationController.text,
                            phone: _phoneTextController.text,
                            name: _nameTextController.text,
                            type: _type,
                            packetId: DateTime.now()
                                .millisecondsSinceEpoch
                                .toString(),
                            owner: _accountRepo.currentUserId,
                            description: _descriptionTextController.text,
                            fileUuids: _selectedFilePaths,
                            location: Location(
                                lat: _location.value.latitude,
                                lon: _location.value.longitude));
                        var res = await _placeRepo.createNewPlace(
                            place, _emailTextController.text);
                        _startUploadPost.value = false;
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
                    },
                    child: Obx(() => _startUploadPost.value
                        ? const SizedBox(
                            height: 40,
                            child: Center(
                              child: CircularProgressIndicator(),
                            ),
                          )
                        : Text(
                            "Submit".tr,
                            style: const TextStyle(fontSize: 18),
                          ))),
              ),
            ),
          )
        ],
      ),
    );
  }
}
