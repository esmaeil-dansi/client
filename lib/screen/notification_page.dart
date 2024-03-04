import 'package:dog_datting_client/db/NotificationType.dart';
import 'package:dog_datting_client/db/Notifications.dart';
import 'package:dog_datting_client/repo/post_repo.dart';
import 'package:dog_datting_client/repo/user_repo.dart';
import 'package:dog_datting_client/screen/chat_page.dart';
import 'package:dog_datting_client/screen/post/post_ui.dart';
import 'package:dog_datting_client/screen/profile/profile_page.dart';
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
  final _userRepo = GetIt.I.get<UserRepo>();
  final _postRepo = GetIt.I.get<PostRepo>();

  @override
  void initState() {
    _userRepo.fetchNotifications();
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
              stream: _userRepo.watchNotification(),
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
                                _userRepo.seenNotification(notify);
                                Get.bottomSheet(Container(
                                  color: Get.theme.canvasColor,
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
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
                                                return const CircularProgressIndicator();
                                              }
                                            })
                                      else if (notify.animalId > 0)
                                        FutureBuilder(
                                            future: _userRepo
                                                .getAnimalById(notify.animalId),
                                            builder: (c, p) {
                                              if (p.hasData && p.data != null) {
                                                return Column(
                                                  children: [
                                                    Text("lost".tr),
                                                    const SizedBox(
                                                      height: 8,
                                                    ),
                                                    buildAnimalUi(p.data!),
                                                    Center(
                                                      child: Padding(
                                                        padding:
                                                            const EdgeInsets
                                                                .all(10.0),
                                                        child: ElevatedButton(
                                                          onPressed: () {
                                                            Navigator.pop(c);
                                                            Get.to(() =>
                                                                ChatPage(
                                                                    chatId: p
                                                                        .data!
                                                                        .owner));
                                                          },
                                                          child: Text(
                                                            "send_message".tr,
                                                            style:
                                                                const TextStyle(
                                                                    fontSize:
                                                                        17),
                                                          ),
                                                        ),
                                                      ),
                                                    )
                                                  ],
                                                );
                                              } else {
                                                return const CircularProgressIndicator();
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
                                          const SizedBox(
                                            width: 20,
                                          ),
                                          IconButton(
                                              onPressed: () {
                                                _userRepo.deleteNotif(notify);
                                              },
                                              icon: const Icon(
                                                  color: Colors.red,
                                                  Icons.delete_forever))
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
