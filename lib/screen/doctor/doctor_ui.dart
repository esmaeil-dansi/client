import 'package:dog_datting_client/db/Doctor.dart';
import 'package:dog_datting_client/repo/account_repo.dart';
import 'package:dog_datting_client/screen/chat_page.dart';
import 'package:dog_datting_client/screen/circle_avatar.dart';
import 'package:dog_datting_client/screen/shared/location_info.dart';
import 'package:dog_datting_client/services/doctor_service.dart';
import 'package:dog_datting_client/services/location_service.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:get/get.dart';
import 'package:get_it/get_it.dart';
import 'package:url_launcher/url_launcher.dart';

class DoctorUi extends StatelessWidget {
  Doctor doctor;
  bool shoeRate;

  DoctorUi(this.doctor, {this.shoeRate = true, super.key});

  final _doctorService = GetIt.I.get<DoctorService>();
  final _locationUtils = GetIt.I.get<LocationService>();
  final _accountRepo = GetIt.I.get<AccountRepo>();
  final _rate = 0.obs;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => buildShowDialog(context, doctor),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 5),
        child: Container(
          height: 110,
          decoration: BoxDecoration(
            border: Border.all(width: 1, color: Get.theme.primaryColor),
            borderRadius: BorderRadius.circular(15), //<-- SEE HERE
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Avatar(
                      doctor.avatarInfo,
                      r: 45,
                      isAvatar: false,
                    ),
                  ),
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 7),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              doctor.name,
                              style: const TextStyle(
                                  fontSize: 23,
                                  overflow: TextOverflow.ellipsis),
                            ),
                            Text(
                              doctor.description,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (doctor.ownerId.isNotEmpty)
                            IconButton(
                                onPressed: () {
                                  Get.to(
                                      () => ChatPage(chatId: doctor.ownerId));
                                },
                                icon: const Icon(CupertinoIcons.chat_bubble)),
                          if (doctor.phoneNumber.isNotEmpty) buildCall(doctor),
                          IconButton(
                              onPressed: () {
                                buildShowDialog(context, doctor);
                              },
                              icon: const Icon(CupertinoIcons.info)),
                          if (doctor.ownerId == _accountRepo.currentUserId ||
                              _accountRepo.isAdmin)
                            IconButton(
                              icon: const Icon(CupertinoIcons.delete),
                              onPressed: () {
                                showDialog(
                                    context: context,
                                    builder: (c) {
                                      return AlertDialog(
                                        content: Text("delete_doctor".tr),
                                        actions: [
                                          ElevatedButton(
                                              style: ElevatedButton.styleFrom(
                                                  backgroundColor:
                                                      Colors.blueAccent),
                                              onPressed: () {
                                                Navigator.pop(c);
                                              },
                                              child: Text("cancel".tr)),
                                          ElevatedButton(
                                              style: ElevatedButton.styleFrom(
                                                  backgroundColor: Colors.red),
                                              onPressed: () {
                                                _doctorService
                                                    .deleteDoctor(doctor);
                                                Navigator.pop(c);
                                              },
                                              child: Text("yes".tr))
                                        ],
                                      );
                                    });
                              },
                            )
                        ],
                      )
                    ],
                  ),
                ],
              ),
              if (shoeRate)
                GestureDetector(
                  behavior: HitTestBehavior.translucent,
                  onTap: () {
                    if (!_accountRepo.isCurrentUser(doctor.ownerId)) {
                      showDialog(
                          context: context,
                          builder: (c) {
                            return AlertDialog(
                              actions: [
                                TextButton(
                                  onPressed: () {
                                    _rate.value = 0;
                                    Navigator.pop(c);
                                  },
                                  child: Text("close".tr),
                                ),
                                Obx(() => _rate.value != 0
                                    ? TextButton(
                                        onPressed: () async {
                                          await _doctorService.rate(
                                              _rate.value, doctor);
                                          if (c.mounted) {
                                            Navigator.pop(c);
                                          }

                                          _rate.value = 0;
                                        },
                                        child: Text("submit".tr))
                                    : const SizedBox.shrink())
                              ],
                              content: SizedBox(
                                height: MediaQuery.of(context).size.height / 4,
                                child: Column(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Avatar(
                                      doctor.avatarInfo,
                                      isAvatar: false,
                                    ),
                                    Obx(
                                      () => RatingBarIndicator(
                                        rating: _rate.value.toDouble(),
                                        itemBuilder: (context, index) =>
                                            Padding(
                                          padding: const EdgeInsets.only(
                                              left: 6, right: 6),
                                          child: GestureDetector(
                                            onTap: () {
                                              _rate.update((val) {
                                                _rate.value = index + 1;
                                              });
                                            },
                                            child: const Icon(
                                              Icons.star,
                                              color: Colors.amber,
                                            ),
                                          ),
                                        ),
                                        itemCount: 5,
                                        itemSize: 40.0,
                                        direction: Axis.horizontal,
                                      ),
                                    )
                                  ],
                                ),
                              ),
                            );
                          });
                    }
                  },
                  child: Padding(
                    padding: const EdgeInsets.only(right: 10, top: 2),
                    child: RatingBarIndicator(
                      rating: double.parse(doctor.rate.toString()),
                      itemBuilder: (context, index) => const Icon(
                        Icons.star,
                        color: Colors.amber,
                      ),
                      itemCount: 5,
                      itemSize: 20.0,
                      direction: Axis.vertical,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> buildShowDialog(BuildContext context, Doctor doctor) async {
    FocusNode().unfocus();
    Get.bottomSheet(
        isScrollControlled: true,
        Container(
            decoration: BoxDecoration(
                color: Get.theme.canvasColor,
                borderRadius: BorderRadius.only(
                    topRight: Radius.circular(20),
                    topLeft: Radius.circular(20))),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: buildColumn(doctor, context),
            )));
  }

  IconButton buildCall(Doctor doctor) {
    return IconButton(
      tooltip: "call".tr,
      icon: const Icon(
        Icons.phone_in_talk_outlined,
        size: 25,
      ),
      onPressed: () {
        launchUrl(Uri.parse('tel:${doctor.phoneNumber}'));
      },
    );
  }

  Widget buildColumn(Doctor doctor, BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          children: [
            Avatar(
              doctor.avatarInfo,
              isAvatar: false,
            ),
            const SizedBox(
              width: 10,
            ),
            Text(doctor.name),
          ],
        ),
        const SizedBox(
          height: 10,
        ),
        LimitedBox(maxHeight: 200, child: Text(doctor.description)),
        const SizedBox(
          height: 5,
        ),
        InputDecorator(
          decoration: InputDecoration(labelText: 'location'.tr),
          child: Column(
            children: [
              Row(
                children: [
                  const Icon(Icons.location_on),
                  FutureBuilder<String?>(
                      future: _locationUtils.getNameOfLocation(
                          longitude: doctor.location.lon,
                          latitude: doctor.location.lat),
                      builder: (context, snapshot) {
                        return Text(snapshot.hasData && snapshot.data != null
                            ? snapshot.data!
                            : "");
                      }),
                ],
              ),
              const SizedBox(
                height: 10,
              ),
              if (doctor.locationDetails.isNotEmpty)
                Column(
                  children: [
                    Row(
                      children: [Text("address".tr)],
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left: 10),
                      child: Row(
                        children: [
                          Text(doctor.locationDetails),
                        ],
                      ),
                    ),
                  ],
                ),
              locationInfo(context: context, location: doctor.location)
            ],
          ),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            if (!doctor.ownerId.isNotEmpty)
              TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                    Get.to(() => ChatPage(chatId: doctor.ownerId));
                  },
                  child: Text("Chat".tr)),
            if (doctor.phoneNumber.isNotEmpty) buildCall(doctor),
          ],
        )
      ],
    );
  }
}
