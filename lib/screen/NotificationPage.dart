import 'package:dog_datting_client/db/Notifications.dart';
import 'package:dog_datting_client/repo/UserRepo.dart';
import 'package:dog_datting_client/screen/CreateNotificationPage.dart';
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
        child: Icon(
          Icons.notification_add_rounded,
          color: Colors.yellowAccent,
        ),
      ),
      appBar: AppBar(
        title: Text("Notifications"),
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
                            return Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Container(
                                height: 60,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  border: Border.all(color: Colors.black),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Row(
                                      children: [
                                        Icon(Icons.notifications_on_outlined),
                                        Text(no[index].body),
                                      ],
                                    ),
                                    Align(
                                        alignment: Alignment.topRight,
                                        child:Padding(
                                          padding: const EdgeInsets.only(right: 3,top: 3),
                                          child: Text(DateFormat('MM/dd/yyyy, hh:mm a')
                                              .format(DateTime.fromMillisecondsSinceEpoch(
                                              no[index].time))
                                              .toString()),
                                        ),)
                                  ],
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
