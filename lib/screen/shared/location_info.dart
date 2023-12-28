import 'package:dog_datting_client/db/Location.dart';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:get/get.dart';
import 'package:latlong2/latlong.dart';

Widget locationInfo(
        {required BuildContext context, required Location location}) =>
    SizedBox(
      height: MediaQuery.of(context).size.height / 3,
      width: MediaQuery.of(context).size.width,
      child: InputDecorator(
        decoration: InputDecoration(labelText: "location_on_map".tr),
        child: FlutterMap(
          options: MapOptions(
            center: LatLng(location.lat, location.lon),
            enableScrollWheel: false,
          ),
          children: [
            TileLayer(
              tileProvider: NetworkTileProvider(),
              urlTemplate: "https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png",
              subdomains: const ['a', 'b', 'c'],
            ),
            MarkerLayer(
              markers: [
                Marker(
                  point: LatLng(location.lat, location.lon),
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
    );
