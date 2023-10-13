import 'package:dog_datting_client/db/NotificationType.dart';
import 'package:dog_datting_client/db/Notifications.dart';
import 'package:dog_datting_client/repo/UserRepo.dart';
import 'package:dog_datting_client/screen/CreateNotificationPage.dart';
import 'package:dog_datting_client/screen/NotificationInfoPage.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class NotificationPage extends StatelessWidget {
  NotificationPage({super.key});

  var _uarRepo = GetIt.I.get<UserRepo>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButtonAnimator: FloatingActionButtonAnimator.scaling,
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Get.to(() => CreateNotificationPage());
        },
        child: const Icon(
          Icons.notification_add_rounded,
          color: Colors.yellowAccent,
        ),
      ),
      appBar: AppBar(
        title: const Text("Notifications"),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          StreamBuilder(
              stream: _uarRepo.watchNotification(),
              builder: (c, s) {
                if (s.hasData && s.data != null && s.data!.isNotEmpty) {
                  List<Notifications> no = s.data!;
                  return Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: ListView.builder(
                          itemCount: no.length,
                          itemBuilder: (c, index) {
                            Notifications notif = no[index];
                            return GestureDetector(
                              onTap: () {
                                Get.to(() =>
                                    NotificationInfoPage(notifications: notif));
                              },
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Container(
                                  height: 60,
                                  decoration: BoxDecoration(
                                    color: Get.theme.focusColor,
                                    border: Border.all(color: Get.theme.cardColor),
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Row(
                                        children: [
                                          Padding(
                                            padding: const EdgeInsets.all(4.0),
                                            child: Icon(
                                              Icons.notifications_on_outlined,
                                              color: notif.type ==
                                                      NotificationType.WARNING
                                                  ? Colors.redAccent
                                                  : notif.type ==
                                                          NotificationType.LOSE
                                                      ? Colors.green
                                                      : Colors.blue,
                                            ),
                                          ),
                                          SizedBox(
                                              width: 100,
                                              child: Text(
                                                no[index].body,
                                                style: TextStyle(
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                ),
                                              )),
                                        ],
                                      ),
                                      Align(
                                        alignment: Alignment.topRight,
                                        child: Padding(
                                          padding: const EdgeInsets.only(
                                              right: 3, top: 3),
                                          child: Text(DateFormat(
                                                  'MM/dd/yyyy, hh:mm a')
                                              .format(DateTime
                                                  .fromMillisecondsSinceEpoch(
                                                      no[index].time))
                                              .toString()),
                                        ),
                                      )
                                    ],
                                  ),
                                ),
                              ),
                            );
                          }),
                    ),
                  );
                } else {
                  return const Center(
                    child: Text("Noy have notifications"),
                  );
                }
              })
        ],
      ),
    );
  }
}
