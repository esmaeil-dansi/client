
import 'package:dog_datting_client/db/Location.dart';
import 'package:dog_datting_client/db/Place.dart';
import 'package:dog_datting_client/models/PlaceType.dart';
import 'package:dog_datting_client/repo/account_repo.dart';
import 'package:dog_datting_client/repo/place_repo.dart';
import 'package:dog_datting_client/screen/shared/attach_image_widget.dart';
import 'package:dog_datting_client/screen/shared/attach_location_widget.dart';
import 'package:get/get.dart';
import 'package:get/get.dart' as getx;
import 'package:latlong2/latlong.dart';
import 'package:get_it/get_it.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'package:fluttertoast/fluttertoast.dart';

class NewPlacePage extends StatefulWidget {
  const NewPlacePage({super.key});

  @override
  State<NewPlacePage> createState() => _NewPlacePageState();
}

class _NewPlacePageState extends State<NewPlacePage> {
  final _selectedFilePaths = <String>[];
  final _startUploadPost = false.obs;

  var _location = const LatLng(0.0, 0.0);

  final _accountRepo = GetIt.I.get<AccountRepo>();
  final _placeRepo = GetIt.I.get<PlaceRepo>();
  final TextEditingController _locationController = TextEditingController();

  final _descriptionTextController = TextEditingController();
  final _nameTextController = TextEditingController();

  final _type = PlaceType.ALL.obs;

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
                  padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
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
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        child: DropdownButtonFormField<PlaceType>(
                          validator: (c) {
                            if (c == null) {
                              return "select_one".tr;
                            }
                            return null;
                          },
                          decoration: InputDecoration(
                            labelText: "Accepted".tr,
                            border: OutlineInputBorder(
                              borderSide:
                                  const BorderSide(width: 3, color: Colors.red),
                              //<-- SEE HERE
                              borderRadius: BorderRadius.circular(10.0),
                            ),
                          ),
                          items: PlaceType.values
                              .map((e) => DropdownMenuItem<PlaceType>(
                                    value: e,
                                    child: Text(e.name),
                                  ))
                              .toList(),
                          onChanged: (value) {
                            _type.update((val) {
                              _type.value = value!;
                            });
                          },
                        ),
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      SelectLocation(
                        locationInfoController: _locationController,
                        showDetails: true,
                        onSelected: (_) => _location = _,
                      ),
                      const Divider(),
                      AttachImageWidget(onAttach: (_){
                        _selectedFilePaths.clear();
                        _selectedFilePaths.addAll(_);
                      },multi: true,),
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
                height: 40,
                child: ElevatedButton(
                    style:
                        ElevatedButton.styleFrom(backgroundColor: Colors.green),
                    onPressed: () async {
                      _startUploadPost.value = true;
                      Place place = Place(
                          name: _nameTextController.text,
                          type: _type.value,
                          packetId:
                              DateTime.now().millisecondsSinceEpoch.toString(),
                          owner: _accountRepo.currentUserId,
                          description: _descriptionTextController.text,
                          fileUuids: _selectedFilePaths,
                          location: Location(
                              lat: _location.latitude,
                              lon: _location.longitude));
                      var res = await _placeRepo.createNewPlace(place);
                      _startUploadPost.value = false;
                      if (res) {
                        Fluttertoast.showToast(
                            msg: "After approval, it will be published",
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
                    },
                    child: Obx(() => _startUploadPost.value
                        ? const SizedBox(
                            height: 30,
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
