import 'package:dog_datting_client/utils/AttachLoation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';

import 'package:get/get.dart';
import 'package:latlong2/latlong.dart';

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
              children: [const Icon(Icons.location_on), Text("Select_on_map".tr)],
            ),
          ));
  }
}
