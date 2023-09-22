import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:geolocator/geolocator.dart';
import 'package:latlong2/latlong.dart';
import 'package:get/get.dart';

class PointToLatLngPage extends StatefulWidget {
  final Position position;
  final Function(LatLng) onSelected;

  const PointToLatLngPage(
      {Key? key, required this.position, required this.onSelected})
      : super(key: key);

  @override
  PointToLatlngPage createState() {
    return PointToLatlngPage();
  }
}

class PointToLatlngPage extends State<PointToLatLngPage> {
  late final MapController mapController = MapController();
  final pointSize = 10.0;
  final pointY = 100.0;
  late LatLng currentLocation;
  late LatLng pointerLocation;

  @override
  void initState() {
    super.initState();
    currentLocation =
        LatLng(widget.position.latitude, widget.position.longitude);
    pointerLocation = currentLocation;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      backgroundColor: theme.colorScheme.surfaceVariant,
      body: ListView(
        shrinkWrap: true,
        children: [
          LimitedBox(
            maxHeight: MediaQuery.of(context).size.height/2,
            child: Stack(
              children: [
                FlutterMap(
                  mapController: mapController,
                  options: MapOptions(
                    onMapEvent: (event) {
                      updatePoint(null, context);
                    },
                    center: pointerLocation,
                    // zoom: DEFAULT_ZOOM_LEVEL,
                    // minZoom: DEFAULT_ZOOM_LEVEL,
                  ),
                  children: [
                    TileLayer(
                      // tilesContainerBuilder: settings.themeIsDark.value
                      //     ? darkModeTilesContainerBuilder
                      //     : null,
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
                                    color: (theme.colorScheme.primary
                                        .withOpacity(0.7)),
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
                                  color: theme.colorScheme.primary,
                                ),
                              ),
                            );
                          },
                        ),
                        Marker(
                          point: pointerLocation,
                          builder: (_) {
                            return GestureDetector(
                              child: Icon(
                                Icons.location_pin,
                                color: Theme.of(context).colorScheme.error,
                                size: 28,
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
                            setState(() {
                              pointerLocation = currentLocation;
                            });
                          },
                          icon: Icon(
                            Icons.my_location,
                            color: Colors.indigo,
                            size: 30,
                          ),
                          color: Colors.white,
                        ),
                        SizedBox(height: 20,),
                        FloatingActionButton(
                          child: Icon(
                            Icons.send_outlined,
                            color: Colors.white,
                            size: 30,
                          ),
                          onPressed: () {
                            widget.onSelected(LatLng(pointerLocation.latitude,
                                pointerLocation.longitude));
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

class AttachLocation {
  final Function(LatLng) onSelected;

  AttachLocation(this.onSelected);

  void showLocation() {
    Get.bottomSheet(
        FutureBuilder<LocationPermission>(
          future: Geolocator.checkPermission(),
          builder: (context, havePermission) {
            if (havePermission.hasData &&
                havePermission.data != null &&
                havePermission.data! == LocationPermission.always) {
              return FutureBuilder<Position>(
                future: Geolocator.getCurrentPosition(),
                builder: (c, position) {
                  if (position.hasData && position.data != null) {
                    return Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        border: Border.all(color: Colors.black),
                        borderRadius: BorderRadius.circular(5),
                      ),
                      height: MediaQuery.of(context).size.height/2,
                      child: PointToLatLngPage(
                        onSelected: onSelected,
                        position: position.data!,
                      ),
                    );
                  } else {
                    return const SizedBox.shrink();
                  }
                },
              );
            } else {
              const defaultPosition = Position(
                longitude: 51.338113116657055,
                latitude: 35.699693143116974,
                timestamp: null,
                accuracy: 0.0,
                altitude: 0.0,
                heading: 0.0,
                speed: 0.0,
                speedAccuracy: 0.0,
              );
              return Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(color: Colors.black),
                  borderRadius: BorderRadius.circular(5),
                ),
                height: MediaQuery.of(context).size.height/3,
                child:
                PointToLatLngPage(
                  position: defaultPosition,
                  onSelected: onSelected,
                ),
              );
            }
          },
        ),
        );
  }
}
