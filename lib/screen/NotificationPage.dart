import 'package:dog_datting_client/db/NotificationType.dart';
import 'package:dog_datting_client/db/Notifications.dart';
import 'package:dog_datting_client/repo/place_repo.dart';
import 'package:dog_datting_client/repo/post_repo.dart';
import 'package:dog_datting_client/repo/user_repo.dart';
import 'package:dog_datting_client/screen/post/post_ui.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class NotificationPage extends StatefulWidget {
  const NotificationPage({super.key});

  @override
  State<NotificationPage> createState() => _NotificationPageState();
}

class _NotificationPageState extends State<NotificationPage> {
  final _uarRepo = GetIt.I.get<UserRepo>();
  final _postRepo = GetIt.I.get<PostRepo>();
  final _placeRepo = GetIt.I.get<PlaceRepo>();

  @override
  void initState() {
    _uarRepo.fetchNotifications();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Notifications".tr),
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
                            Notifications notify = no[index];
                            return GestureDetector(
                              onTap: () {
                                _uarRepo.seenNotification(notify);
                                Get.bottomSheet(Container(
                                  color: Colors.white,
                                  child: Column(
                                    children: [
                                      if (notify.postId > 0)
                                        FutureBuilder(
                                            future: _postRepo
                                                .getPostById(notify.postId),
                                            builder: (c, p) {
                                              if (p.hasData && p.data != null) {
                                                return PostUi(
                                                  post: p.data!,
                                                );
                                              } else {
                                                return const SizedBox(
                                                  child:
                                                      CircularProgressIndicator(),
                                                );
                                              }
                                            })
                                    ],
                                  ),
                                ));
                              },
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Container(
                                  height: 60,
                                  decoration: BoxDecoration(
                                    color: Get.theme.focusColor,
                                    border:
                                        Border.all(color: Get.theme.cardColor),
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceEvenly,
                                        children: [
                                          Padding(
                                            padding: const EdgeInsets.all(4.0),
                                            child: Icon(
                                              Icons.notifications_on_outlined,
                                              color: notify.type ==
                                                      NotificationType.WARNING
                                                  ? Colors.redAccent
                                                  : notify.type ==
                                                          NotificationType.LOSE
                                                      ? Colors.green
                                                      : Colors.blue,
                                            ),
                                          ),
                                          const SizedBox(
                                            width: 30,
                                          ),
                                          if (!notify.isSeen)
                                            const Icon(CupertinoIcons.eye),
                                        ],
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.only(
                                            right: 3, top: 3),
                                        child: Text(
                                            DateFormat('MM/dd/yyyy, hh:mm a')
                                                .format(DateTime
                                                    .fromMillisecondsSinceEpoch(
                                                        no[index].time))
                                                .toString()),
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
                  return Center(
                    child: Text("Not_have_notifications".tr),
                  );
                }
              })
        ],
      ),
    );
  }
}
