import 'package:dog_datting_client/dao/AdminRequestDao.dart';
import 'package:dog_datting_client/db/AdminRequestType.dart';
import 'package:dog_datting_client/repo/user_repo.dart';
import 'package:dog_datting_client/screen/circle_avatar.dart';
import 'package:dog_datting_client/screen/place_ui.dart';
import 'package:dog_datting_client/screen/doctor/doctor_ui.dart';
import 'package:dog_datting_client/screen/shop/shop_ui.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_it/get_it.dart';
import 'package:intl/intl.dart';

class AdminRequestsPage extends StatefulWidget {
  const AdminRequestsPage({super.key});

  @override
  State<AdminRequestsPage> createState() => _AdminRequestsPageState();
}

class _AdminRequestsPageState extends State<AdminRequestsPage> {
  final _adminReqDao = GetIt.I.get<AdminRequestDao>();

  final _userRepo = GetIt.I.get<UserRepo>();

  @override
  void initState() {
    _userRepo.fetchAdminRequest();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Requests".tr),
      ),
      body: StreamBuilder(
        stream: _adminReqDao.watch(),
        builder: (c, s) {
          if (s.hasData && s.data != null && s.data!.isNotEmpty) {
            return ListView.separated(
                itemBuilder: (c, i) {
                  AdminRequestType adminRequestType = s.data![i].type;
                  return Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Avatar(s.data![i].requester),
                            const SizedBox(
                              width: 10,
                            ),
                            FutureBuilder(
                                future: _userRepo.getName(s.data![i].requester),
                                builder: (c, s) {
                                  return Text(
                                    s.data ?? "",
                                    style: const TextStyle(fontSize: 17),
                                  );
                                }),
                            const SizedBox(
                              width: 30,
                            ),
                          ],
                        ),
                        Align(
                          alignment: Alignment.topRight,
                          child: Padding(
                            padding: const EdgeInsets.only(right: 3, top: 3),
                            child: Text(DateFormat('MM/dd/yyyy')
                                .format(DateTime.fromMillisecondsSinceEpoch(
                                    s.data![i].time))
                                .toString()),
                          ),
                        ),
                        GestureDetector(
                          child: Icon(
                            Icons.info_outline,
                            size: 29,
                            color: Get.theme.primaryColor,
                          ),
                          onTap: () {
                            Get.bottomSheet(Container(
                              color: Get.theme.canvasColor,
                              child: Padding(
                                padding: const EdgeInsets.all(12.0),
                                child: Stack(
                                  children: [
                                    ListView(
                                      // mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Padding(
                                          padding: const EdgeInsets.all(8.0),
                                          child: Text((adminRequestType ==
                                                      AdminRequestType.DOCTOR
                                                  ? "new_doctor"
                                                  : adminRequestType ==
                                                          AdminRequestType.SHOP
                                                      ? "new_shop"
                                                      : "new_place")
                                              .tr),
                                        ),
                                        SizedBox(
                                          height: adminRequestType ==
                                                  AdminRequestType.SHOP
                                              ? null
                                              : MediaQuery.of(context)
                                                      .size
                                                      .height /
                                                  2,
                                          width: adminRequestType ==
                                                  AdminRequestType.SHOP
                                              ? null
                                              : 400,
                                          child: adminRequestType ==
                                                  AdminRequestType.SHOP
                                              ? ShopUi(s.data![i].shop!)
                                              : adminRequestType ==
                                                      AdminRequestType.PLACE
                                                  ? PlaceUi(
                                                      place: s.data![i].place!,
                                                    )
                                                  : DoctorUi(
                                                      s.data![i].doctor!,
                                                      shoeRate: false,
                                                    ),
                                        ),
                                      ],
                                    ),
                                    Align(
                                      alignment: Alignment.bottomRight,
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.end,
                                        children: [
                                          ElevatedButton(
                                            onPressed: () {
                                              _userRepo
                                                  .rejectRequest(s.data![i]);
                                              Navigator.pop(c);
                                            },
                                            child: Text("Reject".tr),
                                          ),
                                          const SizedBox(
                                            width: 16,
                                          ),
                                          ElevatedButton(
                                            onPressed: () {
                                              _userRepo
                                                  .submitRequest(s.data![i]);
                                              Navigator.pop(c);
                                            },
                                            child: Text("Submit".tr),
                                          )
                                        ],
                                      ),
                                    )
                                  ],
                                ),
                              ),
                            ));
                          },
                        ),
                        const SizedBox(
                          width: 1,
                        ),
                        IconButton(
                            onPressed: () {
                              _userRepo.rejectRequest(s.data![i]);
                            },
                            icon: const Icon(
                              Icons.delete_outline,
                              color: Colors.redAccent,
                            ))
                      ],
                    ),
                  );
                },
                separatorBuilder: (c, i) => const Divider(
                      thickness: 2,
                    ),
                itemCount: s.data!.length);
          }
          return Center(child: Text("Not_have_request".tr));
        },
      ),
    );
  }
}
