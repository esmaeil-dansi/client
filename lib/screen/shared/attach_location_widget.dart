import 'package:dog_datting_client/utils/attach_location.dart';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';

import 'package:get/get.dart';
import 'package:latlong2/latlong.dart';

class SelectLocation extends StatelessWidget {
  final locationInfoController;
  LatLng? latLng;

  Function(LatLng) onSelected;

  bool showDetails;

  SelectLocation(
      {super.key,
      this.locationInfoController,
      required this.onSelected,
      this.latLng,
      this.showDetails = false});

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
          const SizedBox(
            height: 10,
          ),
          LocationWidget(
            latLng: latLng,
            onSelected: onSelected,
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
        ],
      ),
    );
  }
}

class LocationWidget extends StatefulWidget {
  Function(LatLng) onSelected;
  LatLng? latLng;

  LocationWidget({required this.onSelected, super.key, this.latLng});

  @override
  State<LocationWidget> createState() => _LocationWidgetState();
}

class _LocationWidgetState extends State<LocationWidget> {
  MapController mapController = MapController();

  var latLng = const LatLng(0, 0).obs;

  @override
  void didUpdateWidget(oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.latLng != null) {
      latLng.value = widget.latLng!;
    }
  }

  @override
  void initState() {
    if (widget.latLng != null) {
      latLng.value = widget.latLng!;
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() => latLng.value.longitude != 0
        ? Stack(
            fit: StackFit.passthrough,
            children: [
              SizedBox(
                height: 120,
                child: FlutterMap(
                  mapController: mapController,
                  options: MapOptions(
                    zoom: 17,
                    center: latLng.value,
                    enableScrollWheel: true,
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
                          point: latLng.value,
                          builder: (_) {
                            return GestureDetector(
                              child: Icon(
                                Icons.location_pin,
                                color: Theme.of(context).colorScheme.error,
                                size: 33,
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
                child: Container(
                  decoration: BoxDecoration(
                      color: Colors.black38,
                      borderRadius: BorderRadius.circular(50)),
                  child: IconButton(
                    onPressed: () {
                      AttachLocation(
                              onSelected: (_) {
                                latLng.value = _;
                                widget.onSelected(_);

                                mapController.move(latLng.value, 14);
                              },
                              selectedLocation: latLng.value)
                          .showLocation();
                    },
                    icon: const Icon(
                      Icons.change_circle_outlined,
                      color: Colors.yellowAccent,
                      size: 28,
                    ),
                  ),
                ),
              )
            ],
          )
        : GestureDetector(
            behavior: HitTestBehavior.translucent,
            onTap: () {
              FocusScope.of(context).unfocus();
              AttachLocation(onSelected: (_) {
                latLng.value = _;
                widget.onSelected(_);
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
