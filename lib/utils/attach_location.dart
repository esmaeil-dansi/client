import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:geolocator/geolocator.dart';
import 'package:latlong2/latlong.dart';
import 'package:get/get.dart';

class AttachLocation {
  LatLng? selectedLocation;
  final Function(LatLng) onSelected;

  AttachLocation({required this.onSelected, this.selectedLocation});

  void showLocation() => Get.bottomSheet(
        selectedLocation != null
            ? location(selectedLocation!)
            : FutureBuilder<LocationPermission>(
                future: Geolocator.checkPermission(),
                builder: (context, havePermission) {
                  if (havePermission.hasData && havePermission.data != null) {
                    return FutureBuilder<Position>(
                      future: Geolocator.getCurrentPosition(),
                      builder: (c, position) {
                        if (position.hasData && position.data != null) {
                          return location(LatLng(position.data!.latitude,
                              position.data!.longitude));
                        } else {
                          return Container(
                            color: Colors.white70,
                            child: const Center(
                              child: CircularProgressIndicator(),
                            ),
                          );
                        }
                      },
                    );
                  } else {
                    return Container(
                        color: Colors.white70,
                        child:
                            const Center(child: CircularProgressIndicator()));
                  }
                },
              ),
      );

  Widget location(LatLng latLng) => Container(
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(color: Colors.black),
          borderRadius: BorderRadius.circular(5),
        ),
        height: MediaQuery.of(Get.context!).size.height / 2,
        child: PointToLatLngPage(
          onSelected: onSelected,
          latlng: latLng,
        ),
      );
}

class PointToLatLngPage extends StatefulWidget {
  final LatLng latlng;
  final Function(LatLng) onSelected;

  const PointToLatLngPage(
      {Key? key, required this.latlng, required this.onSelected})
      : super(key: key);

  @override
  PointToLatlngPage createState() {
    return PointToLatlngPage();
  }
}

class PointToLatlngPage extends State<PointToLatLngPage> {
  final MapController mapController = MapController();
  final pointSize = 20.0;
  final pointY = 150.0;
  late LatLng currentLocation;
  late LatLng pointerLocation;

  @override
  void initState() {
    super.initState();
    currentLocation = widget.latlng;
    pointerLocation = currentLocation;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Get.theme.colorScheme.surfaceVariant,
      body: ListView(
        shrinkWrap: true,
        children: [
          LimitedBox(
            maxHeight: MediaQuery.of(context).size.height / 2,
            child: Stack(
              children: [
                FlutterMap(
                  mapController: mapController,
                  options: MapOptions(
                    onMapEvent: (event) {
                      updatePoint(null, context);
                    },
                    center: pointerLocation,
                  ),
                  children: [
                    TileLayer(
                      urlTemplate:
                          'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                      subdomains: const ['a', 'b', 'c'],
                    ),
                    MarkerLayer(
                      markers: [
                        Marker(
                          point: currentLocation,
                          builder: (_) {
                            return Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                // borderRadius: BorderRadius.circular(48.0),
                                boxShadow: [
                                  BoxShadow(
                                    color: (Get.theme.colorScheme.primary
                                        .withOpacity(0.9)),
                                    blurRadius: 20.0,
                                  )
                                ],
                              ),
                              child: Container(
                                width: 20,
                                // height: 200,
                                // padding: EdgeInsets.all(20),
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(color: Colors.white),
                                  color: Get.theme.colorScheme.primary,
                                ),
                              ),
                            );
                          },
                        ),
                        Marker(
                          point: pointerLocation,
                          builder: (_) {
                            return GestureDetector(
                              child: const Icon(
                                Icons.location_pin,
                                color: Colors.purpleAccent,
                                size: 45,
                              ),
                            );
                          },
                        )
                      ],
                    ),
                  ],
                ),
                Align(
                  alignment: Alignment.bottomRight,
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          onPressed: () {
                            pointerLocation = currentLocation;
                            mapController.move(pointerLocation, 14);
                          },
                          icon: const Icon(
                            Icons.my_location,
                            color: Colors.indigo,
                            size: 30,
                          ),
                          color: Colors.white,
                        ),
                        const SizedBox(
                          height: 20,
                        ),
                        FloatingActionButton(
                          child: const Icon(
                            Icons.send_outlined,
                            color: Colors.white,
                            size: 30,
                          ),
                          onPressed: () {
                            widget.onSelected(pointerLocation);
                            Get.back();
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void updatePoint(MapEvent? event, BuildContext context) {
    final pointX = _getPointX(context);
    setState(() {
      final newLocation =
          mapController.pointToLatLng(CustomPoint(pointX, pointY));
      pointerLocation = newLocation;
    });
  }

  double _getPointX(BuildContext context) {
    return MediaQuery.of(context).size.width / 2;
  }
}
