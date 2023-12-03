import 'dart:io';

import 'package:dog_datting_client/db/Location.dart';
import 'package:dog_datting_client/db/Place.dart';
import 'package:dog_datting_client/models/GermanCity.dart';
import 'package:dog_datting_client/models/PlaceType.dart';
import 'package:dog_datting_client/repo/account_repo.dart';
import 'package:dog_datting_client/repo/place_repo.dart';
import 'package:dog_datting_client/screen/stateSelectionPage.dart';
import 'package:dog_datting_client/utils/AttachLoation.dart';
import 'package:get/get.dart';
import 'package:dog_datting_client/utils/selecImageButtomSheet.dart';
import 'package:get/get.dart' as getx;
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:get_it/get_it.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:rxdart/rxdart.dart';
import 'package:fluttertoast/fluttertoast.dart';

class NewPlacePage extends StatefulWidget {
  const NewPlacePage({super.key});

  @override
  State<NewPlacePage> createState() => _NewPlacePageState();
}

class _NewPlacePageState extends State<NewPlacePage> {
  final BehaviorSubject<List<String>> _selectedFilePaths =
      BehaviorSubject.seeded([]);
  final BehaviorSubject<bool> _startUploadPost = BehaviorSubject.seeded(false);

  final getx.Rx<LatLng> _locationInfo = const LatLng(0.0, 0.0).obs;
  Coords? coords;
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
        // flexibleSpace: Container(
        //   decoration: BoxDecoration(
        //     gradient: LinearGradient(
        //       begin: FractionalOffset(0.0, 0.0),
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
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text("New_Place".tr),
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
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
                  SizedBox(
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
                  SizedBox(
                    height: 10,
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    child: DropdownButtonFormField<PlaceType>(
                      validator: (c) {
                        if (c == null) {
                          return "select_one".tr;
                        }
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
                  TextFormField(
                    controller: _locationController,
                    readOnly: true,
                    focusNode: FocusNode(canRequestFocus: false),
                    decoration: InputDecoration(
                      labelText: "location".tr,
                      suffixIcon: const Icon(Icons.arrow_drop_down),
                      border: OutlineInputBorder(
                        borderSide:
                            const BorderSide(width: 3, color: Colors.red),
                        //<-- SEE HERE
                        borderRadius: BorderRadius.circular(5.0),
                      ),
                    ),
                    onTap: () {
                      Get.to(() => StateSelectionPage(
                            onSelected: (_) {
                              coords = _.coords;
                              _locationController.text = "${_.state}-${_.name}";
                            },
                          ));
                    },
                  ),
                  SizedBox(
                    height: 30,
                  ),
                  InputDecorator(
                    decoration: InputDecoration(
                      labelText: 'map'.tr,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10.0),
                      ),
                    ),
                    child: Obx(() => _locationInfo.value.longitude > 0
                        ? Stack(
                            fit: StackFit.passthrough,
                            children: [
                              SizedBox(
                                height: 120,
                                child: FlutterMap(
                                  options: MapOptions(
                                    center: LatLng(_locationInfo.value.latitude,
                                        _locationInfo.value.longitude),
                                    enableScrollWheel: false,
                                  ),
                                  children: [
                                    TileLayer(
                                      tileProvider: NetworkTileProvider(),
                                      urlTemplate:
                                          "https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png",
                                      subdomains: const ['a', 'b', 'c'],
                                    ),
                                    MarkerLayer(
                                      markers: [
                                        Marker(
                                          point: LatLng(
                                              _locationInfo.value.latitude,
                                              _locationInfo.value.longitude),
                                          builder: (_) {
                                            return GestureDetector(
                                              child: Icon(
                                                Icons.location_pin,
                                                color: Theme.of(context)
                                                    .colorScheme
                                                    .error,
                                              ),
                                            );
                                          },
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              Positioned(
                                right: 2,
                                bottom: 2,
                                child: IconButton(
                                  onPressed: () {
                                    AttachLocation((_) {
                                      _locationInfo.update((val) {
                                        _locationInfo.value = _;
                                      });
                                    }).showLocation();
                                  },
                                  icon: const Icon(
                                    Icons.change_circle_outlined,
                                    color: Colors.blueAccent,
                                    size: 28,
                                  ),
                                ),
                              )
                            ],
                          )
                        : IconButton(
                            onPressed: () {
                              FocusScope.of(context).unfocus();

                              AttachLocation((_) {
                                _locationInfo.update((val) {
                                  _locationInfo.value = _;
                                });
                              }).showLocation();
                            },
                            icon: const Icon(Icons.location_on))),
                  ),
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
                                showSelectImageBottomSheet(multi: true, (_) {
                                  _handelAttachImage(_);
                                });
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
                        StreamBuilder(
                          stream: _selectedFilePaths.stream,
                          builder: (c, s) {
                            return Container(
                              child: s.hasData &&
                                      s.data != null &&
                                      s.data!.isNotEmpty
                                  ? Expanded(
                                      child: ListView.builder(
                                          itemCount: s.data?.length,
                                          scrollDirection: Axis.horizontal,
                                          itemBuilder: (c, index) {
                                            return Stack(
                                              children: [
                                                Padding(
                                                  padding:
                                                      const EdgeInsets.all(5),
                                                  child: GestureDetector(
                                                    child: ClipRRect(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              4.0),
                                                      child: Image(
                                                        image: Image.file(File(
                                                                s.data![index]))
                                                            .image,
                                                        fit: BoxFit.cover,
                                                      ),
                                                    ),
                                                    onTap: () {
                                                      Get.to(() => Scaffold(
                                                            appBar: AppBar(),
                                                            body: Padding(
                                                              padding:
                                                                  const EdgeInsets
                                                                      .all(8.0),
                                                              child: Image(
                                                                image: Image.file(File(
                                                                        s.data![
                                                                            index]))
                                                                    .image,
                                                                fit:
                                                                    BoxFit.fill,
                                                              ),
                                                            ),
                                                          ));
                                                    },
                                                  ),
                                                ),
                                                Align(
                                                  alignment: Alignment.topLeft,
                                                  child: Container(
                                                    width: 20,
                                                    height: 20,
                                                    decoration: BoxDecoration(
                                                        color: Colors.white60,
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(50)),
                                                    child: IconButton(
                                                      icon: const Icon(
                                                        CupertinoIcons.clear,
                                                        size: 16,
                                                        color: Colors.redAccent,
                                                      ),
                                                      onPressed: () {
                                                        List<String> p =
                                                            _selectedFilePaths
                                                                .value;
                                                        p.removeAt(index);
                                                        _selectedFilePaths
                                                            .add(p);
                                                      },
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            );
                                          }),
                                    )
                                  : SizedBox(
                                      height:
                                          MediaQuery.of(context).size.height /
                                              2,
                                      child: Center(
                                          child: Text("not_have_image".tr)),
                                    ),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                  Divider(),
                ],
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
                      _startUploadPost.add(true);
                      Place place = Place(
                        name: _nameTextController.text,
                        type: _type.value,
                        packetId:
                            DateTime.now().millisecondsSinceEpoch.toString(),
                        owner: _accountRepo.currentUserId,
                        description: _descriptionTextController.text,
                        fileUuids: _selectedFilePaths.value,
                        location: Location(
                            lat: coords?.lat ?? 0, lon: coords?.lon ?? 0),
                        locationInfo: _locationInfo.value.longitude > 0
                            ? Location(
                                lat: _locationInfo.value.latitude,
                                lon: _locationInfo.value.longitude)
                            : null,
                      );
                      var res = await _placeRepo.createNewPlace(place);
                      _startUploadPost.add(false);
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
                    child: StreamBuilder<bool>(
                        stream: _startUploadPost,
                        builder: (context, snapshot) {
                          if (snapshot.hasData &&
                              snapshot.data != null &&
                              snapshot.data!) {
                            return const SizedBox(
                              height: 30,
                              child: Center(
                                child: CircularProgressIndicator(),
                              ),
                            );
                          }
                          return Text(
                            "Submit".tr,
                            style: const TextStyle(fontSize: 18),
                          );
                        })),
              ),
            ),
          )
        ],
      ),
    );
  }

  void _handelAttachImage(List<String> paths) {
    List<String> f = _selectedFilePaths.value;
    f.addAll(paths);
    _selectedFilePaths.add(f);
  }
}
