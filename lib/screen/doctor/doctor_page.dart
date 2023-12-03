import 'package:dog_datting_client/dao/DoctorDao.dart';
import 'package:dog_datting_client/db/Doctor.dart';
import 'package:dog_datting_client/repo/account_repo.dart';
import 'package:dog_datting_client/screen/ChatPage.dart';
import 'package:dog_datting_client/screen/CircleAvatar.dart';
import 'package:dog_datting_client/screen/doctor/new_doctor_page.dart';
import 'package:dog_datting_client/services/doctorService.dart';
import 'package:dog_datting_client/utils/locationUtils.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:get_it/get_it.dart';
import 'package:get/get.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:latlong2/latlong.dart';

class DoctorPage extends StatefulWidget {
  const DoctorPage({super.key});

  @override
  State<DoctorPage> createState() => _DoctorPageState();
}

class _DoctorPageState extends State<DoctorPage> {
  final _doctorDao = GetIt.I.get<DoctorDao>();
  final _doctorService = GetIt.I.get<DoctorService>();
  final _accountRepo = GetIt.I.get<AccountRepo>();
  final _rate = 0.obs;

  @override
  void initState() {
    _doctorService.fetchDoctors();
    super.initState();
  }

  final _locationUtils = GetIt.I.get<LocationUtils>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      floatingActionButton: Padding(
        padding: const EdgeInsets.all(3.0),
        child: FloatingActionButton(
          backgroundColor: Colors.green,
          child: const Icon(
            IconData(0xf1be, fontFamily: 'MaterialIcons'),
            color: Colors.white,
          ),
          onPressed: () =>
              Get.to(() => const NewDoctorPage(), transition: Transition.zoom),
        ),
      ),
      body: StreamBuilder<List<Doctor>>(
        stream: _doctorDao.watch(),
        builder: (c, d) {
          if (d.hasData && d.data != null && d.data!.isNotEmpty) {
            return Padding(
              padding: const EdgeInsets.only(
                  left: 10, right: 10, top: 14, bottom: 5),
              child: Column(
                children: [
                  TextFormField(
                    decoration: InputDecoration(
                        label: Text("search".tr),
                        border: OutlineInputBorder(
                          borderSide:
                              const BorderSide(width: 3, color: Colors.red),
                          //<-- SEE HERE
                          borderRadius: BorderRadius.circular(
                            50.0,
                          ),
                        ),
                        prefixIcon: const Icon(Icons.search),
                        suffix: GestureDetector(
                          onTap: () {
                            // Navigator.push(context, MaterialPageRoute(builder: ));
                          },
                          child: const Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              SizedBox(
                                  height: 22,
                                  child: VerticalDivider(
                                    color: Colors.blueGrey,
                                  )),
                              Icon(
                                CupertinoIcons.location_solid,
                                size: 18,
                              ),
                              Text("2 city"),
                            ],
                          ),
                        )),
                  ),
                  Expanded(
                    child: ListView.builder(
                        itemCount: d.data!.length,
                        itemBuilder: (c, i) {
                          Doctor doctor = d.data![i];
                          return LimitedBox(
                            maxHeight: 200,
                            child: GestureDetector(
                              onTap: () => buildShowDialog(context, doctor),
                              child: Padding(
                                padding: const EdgeInsets.all(10.0),
                                child: Container(
                                  decoration: BoxDecoration(
                                    border: Border.all(
                                        width: 1,
                                        color: Get.theme.primaryColor),
                                    borderRadius: BorderRadius.circular(
                                        10), //<-- SEE HERE
                                  ),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        children: [
                                          Padding(
                                            padding: const EdgeInsets.all(8.0),
                                            child: Avatar(
                                              doctor.avatarInfo,
                                              r: 50,
                                              isAvatar: false,
                                            ),
                                          ),
                                          Column(
                                            mainAxisSize: MainAxisSize.min,
                                            mainAxisAlignment:
                                                MainAxisAlignment.start,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Padding(
                                                padding: const EdgeInsets.only(
                                                    left: 7),
                                                child: Column(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceEvenly,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Text(
                                                      doctor.name,
                                                      style: const TextStyle(
                                                          fontSize: 23,
                                                          overflow: TextOverflow
                                                              .ellipsis),
                                                    ),
                                                    LimitedBox(
                                                        maxWidth: 200,
                                                        maxHeight: 50,
                                                        child: Text(
                                                          doctor.description,
                                                          overflow: TextOverflow
                                                              .ellipsis,
                                                        )),
                                                  ],
                                                ),
                                              ),
                                              Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.start,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  IconButton(
                                                      onPressed: () {
                                                        Get.to(() => ChatPage(
                                                            chatId: doctor
                                                                .ownerId));
                                                      },
                                                      icon: const Icon(
                                                          CupertinoIcons
                                                              .chat_bubble)),
                                                  IconButton(
                                                      onPressed: () {
                                                        buildShowDialog(
                                                            context, doctor);
                                                      },
                                                      icon: const Icon(
                                                          CupertinoIcons.info)),
                                                ],
                                              )
                                            ],
                                          ),
                                        ],
                                      ),
                                      GestureDetector(
                                        behavior: HitTestBehavior.translucent,
                                        onTap: () {
                                          if (!_accountRepo
                                              .isCurrentUser(doctor.ownerId)) {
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
                                                              onPressed:
                                                                  () async {
                                                                await _doctorService
                                                                    .rate(
                                                                        _rate
                                                                            .value,
                                                                        doctor);
                                                                if (c.mounted) {
                                                                  Navigator.pop(
                                                                      c);
                                                                }

                                                                _rate.value = 0;
                                                              },
                                                              child: Text(
                                                                  "submit".tr))
                                                          : const SizedBox
                                                              .shrink())
                                                    ],
                                                    content: SizedBox(
                                                      height:
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .height /
                                                              4,
                                                      child: Column(
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .spaceBetween,
                                                        children: [
                                                          Avatar(
                                                            doctor.avatarInfo,
                                                            isAvatar: false,
                                                          ),
                                                          Obx(
                                                            () =>
                                                                RatingBarIndicator(
                                                              rating: _rate
                                                                  .value
                                                                  .toDouble(),
                                                              itemBuilder:
                                                                  (context,
                                                                          index) =>
                                                                      Padding(
                                                                padding:
                                                                    const EdgeInsets
                                                                        .only(
                                                                        left: 6,
                                                                        right:
                                                                            6),
                                                                child:
                                                                    GestureDetector(
                                                                  onTap: () {
                                                                    _rate.update(
                                                                        (val) {
                                                                      _rate.value =
                                                                          index +
                                                                              1;
                                                                    });
                                                                  },
                                                                  child:
                                                                      const Icon(
                                                                    Icons.star,
                                                                    color: Colors
                                                                        .amber,
                                                                  ),
                                                                ),
                                                              ),
                                                              itemCount: 5,
                                                              itemSize: 40.0,
                                                              direction: Axis
                                                                  .horizontal,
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
                                          padding: const EdgeInsets.only(
                                              right: 10, top: 2),
                                          child: RatingBarIndicator(
                                            rating: double.parse(
                                                doctor.rate.toString()),
                                            itemBuilder: (context, index) =>
                                                const Icon(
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
                            ),
                          );
                        }),
                  ),
                ],
              ),
            );
          }
          return const Center(child: CircularProgressIndicator());
        },
      ),
    );
  }

  Future<dynamic> buildShowDialog(BuildContext context, Doctor doctor) {
    FocusNode().unfocus();
    return showDialog(
        context: context,
        builder: (c) => AlertDialog(
              actions: [
                TextButton(
                    onPressed: () => Navigator.pop(c), child: Text("Close".tr)),
                TextButton(
                    onPressed: () {
                      Navigator.pop(c);
                      Get.to(() => ChatPage(chatId: doctor.ownerId));
                    },
                    child: Text("Chat".tr)),
              ],
              content: Column(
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
                                  return Text(
                                      snapshot.hasData && snapshot.data != null
                                          ? snapshot.data!
                                          : "");
                                }),
                          ],
                        ),
                        Text(doctor.locationDetails),
                        if (doctor.locationInfo != null)
                          SizedBox(
                            height: MediaQuery.of(context).size.height / 3,
                            width: MediaQuery.of(context).size.width,
                            child: InputDecorator(
                              decoration: InputDecoration(
                                  labelText: "location_on_map".tr),
                              child: FlutterMap(
                                options: MapOptions(
                                  center: LatLng(doctor.locationInfo!.lat,
                                      doctor.locationInfo!.lon),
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
                                        point: LatLng(doctor.locationInfo!.lat,
                                            doctor.locationInfo!.lon),
                                        builder: (_) {
                                          return GestureDetector(
                                            child: Icon(
                                              Icons.location_pin,
                                              color: Theme.of(context)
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
                      ],
                    ),
                  ),
                ],
              ),
            ));
  }
}
