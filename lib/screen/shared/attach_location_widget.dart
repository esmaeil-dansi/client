import 'package:dog_datting_client/screen/stateSelectionPage.dart';
import 'package:dog_datting_client/utils/attach_location.dart';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';

import 'package:get/get.dart';
import 'package:latlong2/latlong.dart';

class SelectLocation extends StatelessWidget {
  final locationInfoController;

  bool showDetails;

  Rx<LatLng>? latLng;

  Function(LatLng latLng) onSelected;

  SelectLocation(
      {super.key,
      required this.locationInfoController,
      required this.onSelected,
      this.latLng,
      this.showDetails = false});

  final TextEditingController _locationController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return InputDecorator(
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
                            onSelected(_.latLng);
                            _locationController.text = "${_.state}-${_.name}";
                          },
                        ),
                    transition: Transition.size);
              },
            ),
          ),
          const SizedBox(
            height: 7,
          ),
          if (showDetails)
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextField(
                controller: locationInfoController,
                decoration: InputDecoration(
                  hintText: "location_details".tr,
                ),
              ),
            ),
          const SizedBox(
            height: 10,
          ),
          if (latLng != null) AttachLocationWidget(location: latLng!),
          const SizedBox(
            height: 7,
          ),
        ],
      ),
    );
  }
}

class AttachLocationWidget extends StatelessWidget {
  Rx<LatLng> location;

  AttachLocationWidget({required this.location, super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() => location.value.longitude != 0
        ? Stack(
            fit: StackFit.passthrough,
            children: [
              SizedBox(
                height: 120,
                child: FlutterMap(
                  options: MapOptions(
                    center: LatLng(
                        location.value.latitude, location.value.longitude),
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
                          point: LatLng(location.value.latitude,
                              location.value.longitude),
                          builder: (_) {
                            return GestureDetector(
                              child: Icon(
                                Icons.location_pin,
                                color: Theme.of(context).colorScheme.error,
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
                      location.update((val) {
                        location.value = _;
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
        : GestureDetector(
            behavior: HitTestBehavior.translucent,
            onTap: () {
              FocusScope.of(context).unfocus();

              AttachLocation((_) {
                location.update((val) {
                  location.value = _;
                });
              }).showLocation();
            },
            child: Column(
              children: [
                const Icon(Icons.location_on),
                Text("Select_on_map".tr)
              ],
            ),
          ));
  }
}
