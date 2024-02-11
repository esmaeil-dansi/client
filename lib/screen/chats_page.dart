import 'package:dog_datting_client/dao/ChatDao.dart';
import 'package:dog_datting_client/db/Chat.dart';
import 'package:dog_datting_client/repo/user_repo.dart';
import 'package:dog_datting_client/repo/message_repo.dart';
import 'package:dog_datting_client/screen/chat_page.dart';
import 'package:dog_datting_client/screen/circle_avatar.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:get/get.dart';

// ignore: depend_on_referenced_packages
import 'package:get_it/get_it.dart';

class ChatsPage extends StatefulWidget {
  const ChatsPage({super.key});

  @override
  State<ChatsPage> createState() => _ChatsPageState();
}

class _ChatsPageState extends State<ChatsPage> {
  final _chatDao = GetIt.I.get<ChatDao>();
  final _messageRepo = GetIt.I.get<MessageRepo>();
  final _userRepo = GetIt.I.get<UserRepo>();

  @override
  void initState() {
    super.initState();
    _messageRepo.fetchChats();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Chats".tr),
      ),
      body: Center(
        child: StreamBuilder<List<Chat>>(
          stream: _chatDao.watch(),
          builder: (c, chats) {
            if (chats.hasData && chats.data != null && chats.data!.isNotEmpty) {
              return ListView.builder(
                  itemCount: chats.data!.length,
                  itemBuilder: (c, index) {
                    return Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Container(
                        decoration: BoxDecoration(
                            border: Border.all(color: Colors.black),
                            borderRadius: BorderRadius.circular(10),
                            color: Get.theme.focusColor),
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: GestureDetector(
                            onTap: () {
                              Get.to(
                                  () => ChatPage(
                                      chatId: chats.data![index].chatId),
                                  transition: Transition.fadeIn);
                            },
                            behavior: HitTestBehavior.translucent,
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    Avatar(chats.data![index].chatId),
                                    const SizedBox(
                                      width: 10,
                                    ),
                                    Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        FutureBuilder<String?>(
                                            future: _userRepo.getName(
                                                chats.data![index].chatId),
                                            builder: (c, n) {
                                              if (n.hasData && n.data != null) {
                                                return LimitedBox(
                                                  maxWidth:
                                                      MediaQuery.of(context)
                                                              .size
                                                              .width /
                                                          4,
                                                  child: Text(
                                                    n.data!,
                                                    style: const TextStyle(
                                                      fontSize: 17,
                                                    ),
                                                    overflow: TextOverflow.clip,
                                                  ),
                                                );
                                              }
                                              return const SizedBox.shrink();
                                            }),
                                        LimitedBox(
                                          maxWidth: MediaQuery.of(context)
                                                  .size
                                                  .width /
                                              4,
                                          child: Text(
                                            chats.data![index].lastMessage,
                                            style: TextStyle(
                                                color: Get.theme.hintColor),
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                                Align(
                                  alignment: Alignment.topRight,
                                  child: Text(
                                    DateFormat('MM/dd/yyyy, hh:mm a')
                                        .format(
                                            DateTime.fromMillisecondsSinceEpoch(
                                                chats.data![index].lastTime))
                                        .toString(),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  });
            }
            return Text("Empty".tr);
          },
        ),
      ),
    );
  }
}
