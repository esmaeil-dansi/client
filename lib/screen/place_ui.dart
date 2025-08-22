import 'package:dog_datting_client/db/Place.dart';
import 'package:dog_datting_client/models/PlaceType.dart';
import 'package:dog_datting_client/repo/place_repo.dart';
import 'package:dog_datting_client/screen/shared/file_ui.dart';
import 'package:dog_datting_client/screen/shared/loader.dart';
import 'package:dog_datting_client/screen/shared/location_info.dart';
import 'package:dog_datting_client/services/location_service.dart';
import 'package:flutter/cupertino.dart';
import 'package:dog_datting_client/screen/chat_page.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:flutter_image_slideshow/flutter_image_slideshow.dart';
import 'package:url_launcher/url_launcher.dart';

import 'circle_avatar.dart';
import 'package:get/get.dart';

class PlaceUi extends StatelessWidget {
  final Place place;
  final bool showSendMessage;
  final bool showFavorite;
  final bool showDelete;
  final bool showAvatar;

  PlaceUi({
    super.key,
    required this.place,
    this.showSendMessage = false,
    this.showDelete = false,
    this.showFavorite = true,
    this.showAvatar = true,
  });

  final _locationUtils = GetIt.I.get<LocationService>();
  final _placeRepo = GetIt.I.get<PlaceRepo>();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 10, bottom: 10, left: 10, right: 10),
      child: Column(
        children: [
          Stack(
            children: [
              Padding(
                padding: const EdgeInsets.only(bottom: 20),
                child: place.fileUuids.isNotEmpty
                    ? ImageSlideshow(
                        autoPlayInterval: 0,
                        isLoop: false,
                        children: place.fileUuids
                            .map((e) => Container(
                                  decoration: BoxDecoration(
                                      boxShadow: const [
                                        BoxShadow(
                                          color: Colors.black54,
                                          spreadRadius: 0,
                                          blurRadius: 1,
                                          offset: Offset(0, 2),
                                        ),
                                      ],
                                      border: Border.all(
                                          color: Colors.black26, width: 1),
                                      borderRadius: BorderRadius.circular(20)),
                                  child: FileUi(
                                    e,
                                    isClickAble: true,
                                  ),
                                ))
                            .toList(),
                      )
                    : buildDefaultImage(Icons.house),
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
                            // onTap: () => Navigator.of(context).push(
                            //     MaterialPageRoute(
                            //         builder: (c) =>
                            //             UserPage(userId: place.owner))
                            // ),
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
                        _placeRepo.delete(place);
                      },
                    )),
            ],
          ),
          Stack(
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 16),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        if (place.type.contains(PlaceType.DOG))
                          const Text('🐶'),
                        if (place.type.contains(PlaceType.CAT))
                          const Text('🐱'),
                        if (place.type.contains(PlaceType.HORSE))
                          const Text('🐴'),
                        if (place.type.contains(PlaceType.RABBIT))
                          const Text('🐇'),
                      ],
                    ),
                    Row(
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
                              return SizedBox(
                                width: 110,
                                child: Text(
                                  snapshot.hasData && snapshot.data != null
                                      ? snapshot.data!
                                      : "",
                                  style: TextStyle(fontSize: 11),
                                ),
                              );
                            }),
                      ],
                    ),
                  ],
                ),
              ),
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
                        Get.bottomSheet(
                            isScrollControlled: true,
                            Container(
                              decoration:  BoxDecoration(
                                  color: Get.theme.canvasColor,
                                  borderRadius: BorderRadius.only(
                                      topRight: Radius.circular(20),
                                      topLeft: Radius.circular(20))),
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    TextField(
                                      readOnly: true,
                                      controller: TextEditingController(
                                          text: place.type
                                              .map((e) => e.name.toLowerCase())
                                              .join(",")),
                                      decoration: InputDecoration(
                                          labelText: "Accepted".tr),
                                    ),
                                    const SizedBox(
                                      height: 5,
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: TextField(
                                        decoration: InputDecoration(
                                            labelText: "description".tr),
                                        controller: TextEditingController(
                                            text: place.description),
                                        // overflow: TextOverflow.clip,
                                      ),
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
                                                              .location.lat),
                                                  builder: (context, snapshot) {
                                                    return SizedBox(
                                                      width: Get.width / 2,
                                                      child: Text(
                                                        snapshot.hasData &&
                                                                snapshot.data !=
                                                                    null
                                                            ? snapshot.data!
                                                            : "",
                                                        overflow:
                                                            TextOverflow.clip,
                                                      ),
                                                    );
                                                  }),
                                            ],
                                          ),
                                          if (place.address.isNotEmpty)
                                            Column(
                                              children: [
                                                Row(
                                                  children: [
                                                    Text("address".tr)
                                                  ],
                                                ),
                                                Padding(
                                                  padding:
                                                      const EdgeInsets.only(
                                                          left: 10),
                                                  child: Row(
                                                    children: [
                                                      Text(place.address),
                                                    ],
                                                  ),
                                                ),
                                              ],
                                            ),
                                          locationInfo(
                                              context: context,
                                              location: place.location)
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ));
                      },
                    ),
                    if (place.owner.isNotEmpty)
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
                    if (place.phone.isNotEmpty)
                      IconButton(
                        tooltip: "call".tr,
                        icon: const Icon(
                          Icons.phone_in_talk_outlined,
                          size: 23,
                        ),
                        onPressed: () {
                          launchUrl(Uri.parse('tel:${place.phone}'));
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
