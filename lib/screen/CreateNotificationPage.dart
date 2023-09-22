import 'dart:io';

import 'package:dog_datting_client/db/Location.dart';
import 'package:dog_datting_client/db/NotificationType.dart';
import 'package:dog_datting_client/db/Notifications.dart';
import 'package:dog_datting_client/repo/AccountRepo.dart';
import 'package:dog_datting_client/repo/UserRepo.dart';
import 'package:dog_datting_client/utils/AttachLoation.dart';
import 'package:dog_datting_client/utils/selecImageButtomSheet.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:get_it/get_it.dart';

class CreateNotificationPage extends StatelessWidget {
  final _textController = TextEditingController();

  final _path = "".obs;
  final Rx<LatLng> _location = const LatLng(0, 0).obs;
  final _type = NotificationType.WARNING.obs;

  final _key = GlobalKey<FormState>();

  final _accountRepo = GetIt.I.get<AccountRepo>();

  CreateNotificationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: FractionalOffset(0.0, 0.0),
              end: FractionalOffset(1.0, 1.0),
              colors: <Color>[
                Colors.deepPurple.shade400,
                Colors.blue,
              ],
              stops: <double>[0.0, 1.0],
              tileMode: TileMode.decal,
            ),
          ),
        ),
        title: Text("Create new notification"),
      ),
      body: Stack(
        children: [
          Padding(
            padding:
                const EdgeInsets.only(top: 10, left: 8, right: 8, bottom: 100),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    child: Form(
                      key: _key,
                      child: DropdownButtonFormField<NotificationType>(
                        validator: (c) {
                          if (c == null) {
                            return "select one";
                          }
                        },
                        decoration: InputDecoration(
                          labelText: "type",
                          border: OutlineInputBorder(
                            borderSide:
                                const BorderSide(width: 3, color: Colors.red),
                            borderRadius: BorderRadius.circular(10.0),
                          ),
                        ),
                        items: NotificationType.values
                            .map((e) => DropdownMenuItem<NotificationType>(
                                  value: e,
                                  child: Text(e.name.toLowerCase()),
                                ))
                            .toList(),
                        onChanged: (value) {
                          _type.update((val) {
                            _type.value = value!;
                          });
                        },
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  TextFormField(
                    maxLines: 3,
                    controller: _textController,
                    decoration: InputDecoration(
                      labelText: "description",
                      // suffixIcon: const Icon(Icons.arrow_drop_down),
                      border: OutlineInputBorder(
                        borderSide:
                            const BorderSide(width: 3, color: Colors.red),
                        //<-- SEE HERE
                        borderRadius: BorderRadius.circular(5.0),
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  InputDecorator(
                    decoration: InputDecoration(
                      labelText: 'Image',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10.0),
                      ),
                    ),
                    child: Obx(() => _path.value.isNotEmpty
                        ? Stack(
                            // alignment: Alignment.center,
                            fit: StackFit.passthrough,
                            children: [
                              LimitedBox(
                                maxHeight: 200,
                                child: ClipRRect(
                                    borderRadius: BorderRadius.circular(5),
                                    child: Image(
                                      image:
                                          Image.file(File(_path.value)).image,
                                      fit: BoxFit.fill,
                                    )),
                              ),
                              Positioned(
                                right: 10,
                                bottom: 10,
                                child: IconButton(
                                  onPressed: () {
                                    showSelectImageBottomSheet((path) => {
                                          _path.update((val) {
                                            _path.value = path.first;
                                          })
                                        });
                                  },
                                  icon: const Icon(
                                    Icons.change_circle_outlined,
                                    color: Colors.yellowAccent,
                                    size: 28,
                                  ),
                                ),
                              )
                            ],
                          )
                        : IconButton(
                            onPressed: () {
                              FocusScope.of(context).unfocus();
                              showSelectImageBottomSheet((path) => {
                                    _path.update((val) {
                                      _path.value = path.first;
                                    })
                                  });
                            },
                            icon: const Icon(Icons.add_a_photo))),
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  InputDecorator(
                    decoration: InputDecoration(
                      labelText: 'location',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10.0),
                      ),
                    ),
                    child: Obx(() => _location.value.longitude != 0
                        ? Stack(
                            fit: StackFit.passthrough,
                            children: [
                              SizedBox(
                                height: 120,
                                child: FlutterMap(
                                  options: MapOptions(
                                    center: LatLng(_location.value.latitude,
                                        _location.value.longitude),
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
                                              _location.value.latitude,
                                              _location.value.longitude),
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
                                      _location.update((val) {
                                        _location.value = _;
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
                                _location.update((val) {
                                  _location.value = _;
                                });
                              }).showLocation();
                            },
                            icon: const Icon(Icons.location_on))),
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
                      backgroundColor: Colors.green),
                  child: const Text(
                    "Send",
                    style: TextStyle(fontSize: 20),
                  ),
                  onPressed: () {
                    Notifications notif = Notifications(
                        packetId: _accountRepo.currentUserId +
                            DateTime.now().millisecondsSinceEpoch.toString(),
                        senderId: _accountRepo.currentUserId,
                        location: _location.value.longitude > 0
                            ? Location(
                                lat: _location.value.latitude,
                                lon: _location.value.longitude)
                            : null,
                        time: DateTime.now().millisecondsSinceEpoch,
                        fileId: _path.value,
                        type: _type.value,
                        body: _textController.text);
                    GetIt.I.get<UserRepo>().createNotification(notif);
                    Get.back();
                  },
                )),
          ),
        ],
      ),
    );
  }
}
