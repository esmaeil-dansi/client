import 'dart:io';

import 'package:dog_datting_client/db/Notifications.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:get_it/get_it.dart';

class NotificationInfoPage extends StatelessWidget {
  final Notifications notifications;

  const NotificationInfoPage({required this.notifications, super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(notifications.type.name),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(
              height: 10,
            ),
            Padding(
              padding: const EdgeInsets.only(left: 20, right: 20),
              child: InputDecorator(
                decoration: InputDecoration(labelText: "description"),
                child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(5),
                      border: Border.all(
                        //<-- SEE HERE
                        width: 1,
                      ),
                    ),
                    child: Row(
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Text(
                            notifications.body,
                            style: TextStyle(fontSize: 19),
                          ),
                        ),
                      ],
                    )),
              ),
            ),
            SizedBox(
              height: 20,
            ),
            if (notifications.location != null)
              SizedBox(
                height: MediaQuery.of(context).size.height / 3,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: InputDecorator(
                    decoration: InputDecoration(labelText: "location"),
                    child: FlutterMap(
                      options: MapOptions(
                        center: LatLng(notifications.location!.lat,
                            notifications.location!.lon),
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
                              point: LatLng(notifications.location!.lat,
                                  notifications.location!.lon),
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
                ),
              ),
            SizedBox(
              height: 10,
            ),
            if (notifications.fileId != null && notifications.fileId.isNotEmpty)
              Padding(
                padding: const EdgeInsets.all(20.0),
                child: InputDecorator(
                  decoration: InputDecoration(labelText: "image"),
                  child: ClipRRect(
                      borderRadius: BorderRadius.circular(5),
                      child: Image(
                        image: notifications.fileId.startsWith("http")
                            ? Image.network(notifications.fileId).image
                            : Image.file(File(notifications.fileId)).image,
                        fit: BoxFit.fitWidth,
                      )),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
