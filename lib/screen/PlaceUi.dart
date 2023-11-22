
import 'package:dog_datting_client/db/Place.dart';
import 'package:dog_datting_client/screen/UserPage.dart';
import 'package:dog_datting_client/screen/shared/ImageUI.dart';
import 'package:dog_datting_client/screen/shared/loader.dart';
import 'package:dog_datting_client/utils/locationUtils.dart';
import 'package:flutter/cupertino.dart';
import 'package:dog_datting_client/screen/ChatPage.dart';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:get_it/get_it.dart';
import 'package:flutter_image_slideshow/flutter_image_slideshow.dart';
import 'package:latlong2/latlong.dart';

import 'CircleAvatar.dart';
import 'package:get/get.dart';

class PlaceUi extends StatelessWidget {
  final Place place;
  final bool showSendMessage;
  final bool showFavorite;
  final bool showDelete;
  final bool showAvatar;
  final bool showComment;

  PlaceUi(
      {super.key,
      required this.place,
      this.showSendMessage = false,
      this.showDelete = false,
      this.showFavorite = true,
      this.showAvatar = true,
      this.showComment = true});

  final _locationUtils = GetIt.I.get<LocationUtils>();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 30, bottom: 30, left: 30, right: 30),
      child: Column(
        // crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Stack(
            children: [
              Padding(
                padding: const EdgeInsets.only(bottom: 20),
                child: place.fileUuids.isNotEmpty
                    ? ImageSlideshow(
                        autoPlayInterval: 4000,
                        isLoop: true,
                        children: place.fileUuids
                            .map((e) => ImageUi(fileUid: e))
                            .toList(),
                      )
                    : buildLoader(),
              ),
              if (showAvatar)
                Positioned(
                    left: 10,
                    bottom: 0,
                    child: SizedBox(
                      width: 50,
                      height: 50,
                      child: Container(
                          decoration: BoxDecoration(
                              border: Border.all(
                                  color: Colors.lightGreenAccent, width: 3),
                              borderRadius: BorderRadius.circular(50)),
                          child: GestureDetector(
                            child: Avatar(place.owner),
                            onTap: () => Navigator.of(context).push(
                                MaterialPageRoute(
                                    builder: (c) =>
                                        UserPage(userId: place.owner))),
                          )),
                    )),
              if (showDelete)
                Padding(
                    padding: const EdgeInsets.only(right: 5, top: 5),
                    child: IconButton(
                      icon: const Icon(
                        Icons.delete,
                        color: Colors.redAccent,
                      ),
                      onPressed: () {
                        // _postRepo.deletePost(place);
                      },
                    )),
              // if (showFavorite)
              //   Padding(
              //       padding: const EdgeInsets.only(left: 5, top: 5),
              //       child: IconButton(
              //         icon: Icon(
              //           place.isFavorite
              //               ? Icons.favorite
              //               : Icons.favorite_border,
              //           color: place.isFavorite ? Colors.blue : null,
              //         ),
              //         onPressed: () {
              //           place.isFavorite = !place.isFavorite;
              //           _postDao.save(place);
              //         },
              //       )),
            ],
          ),
          Stack(
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 16),
                child: Row(
                  children: [
                    const Icon(
                      Icons.location_on,
                      color: Colors.green,
                    ),
                    FutureBuilder<String?>(
                        future: _locationUtils.getNameOfLocation(
                            longitude: place.location.lon,
                            latitude: place.location.lat),
                        builder: (context, snapshot) {
                          return Text(snapshot.hasData && snapshot.data != null
                              ? snapshot.data!
                              : "");
                        }),
                  ],
                ),
              ),
              if (showComment)
                Padding(
                  padding: const EdgeInsets.only(top: 20, left: 10),
                  child: SizedBox(
                      width: MediaQuery.of(context).size.width * 2 / 3,
                      child: Text(
                        place.description,
                        overflow: TextOverflow.ellipsis,
                      )),
                ),
              if (showComment)
                Align(
                  alignment: Alignment.bottomRight,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      IconButton(
                        tooltip: "info".tr,
                        icon: const Icon(
                          CupertinoIcons.info,
                          size: 20,
                        ),
                        onPressed: () {
                          showDialog(
                              context: context,
                              builder: (c) => AlertDialog(
                                    content: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        TextField(
                                          readOnly: true,
                                          controller: TextEditingController(
                                              text: place.type.name),
                                          decoration: InputDecoration(
                                              labelText: "Accepted".tr),
                                        ),
                                        const SizedBox(
                                          height: 5,
                                        ),
                                        InputDecorator(
                                          decoration: InputDecoration(
                                              labelText: "location".tr),
                                          child: Column(
                                            children: [
                                              Row(
                                                children: [
                                                  const Icon(Icons.location_on),
                                                  FutureBuilder<String?>(
                                                      future: _locationUtils
                                                          .getNameOfLocation(
                                                              longitude: place
                                                                  .location.lon,
                                                              latitude: place
                                                                  .location
                                                                  .lat),
                                                      builder:
                                                          (context, snapshot) {
                                                        return Text(snapshot
                                                                    .hasData &&
                                                                snapshot.data !=
                                                                    null
                                                            ? snapshot.data!
                                                            : "");
                                                      }),
                                                ],
                                              ),
                                              if (place.locationInfo != null)
                                                SizedBox(
                                                  height: 400,
                                                  width: MediaQuery.of(context)
                                                      .size
                                                      .width,
                                                  child: InputDecorator(
                                                    decoration: InputDecoration(
                                                        labelText:
                                                            "location_on_map"
                                                                .tr),
                                                    child: Padding(
                                                      padding:
                                                          const EdgeInsets.all(
                                                              4.0),
                                                      child: FlutterMap(
                                                        options: MapOptions(
                                                          center: LatLng(
                                                              place
                                                                  .locationInfo!
                                                                  .lat,
                                                              place
                                                                  .locationInfo!
                                                                  .lon),
                                                          enableScrollWheel:
                                                              false,
                                                        ),
                                                        children: [
                                                          TileLayer(
                                                            tileProvider:
                                                                NetworkTileProvider(),
                                                            urlTemplate:
                                                                "https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png",
                                                            subdomains: const [
                                                              'a',
                                                              'b',
                                                              'c'
                                                            ],
                                                          ),
                                                          MarkerLayer(
                                                            markers: [
                                                              Marker(
                                                                point: LatLng(
                                                                    place
                                                                        .locationInfo!
                                                                        .lat,
                                                                    place
                                                                        .locationInfo!
                                                                        .lon),
                                                                builder: (_) {
                                                                  return GestureDetector(
                                                                    child: Icon(
                                                                      Icons
                                                                          .location_pin,
                                                                      color: Theme.of(
                                                                              context)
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
                                                  ),
                                                ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                    actions: [
                                      TextButton(
                                          onPressed: () {
                                            Navigator.pop(c);
                                          },
                                          child: Text("close".tr))
                                    ],
                                  ));
                        },
                      ),
                      IconButton(
                        tooltip: "message".tr,
                        icon: const Icon(
                          CupertinoIcons.conversation_bubble,
                          size: 20,
                        ),
                        onPressed: () {
                          Navigator.of(context).push(MaterialPageRoute(
                              builder: (c) => ChatPage(chatId: place.owner)));
                        },
                      ),
                    ],
                  ),
                )
            ],
          )
        ],
      ),
    );
  }
}
