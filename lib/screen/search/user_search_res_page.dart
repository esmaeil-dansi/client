import 'package:dog_datting_client/db/User.dart';
import 'package:dog_datting_client/screen/chat_page.dart';
import 'package:dog_datting_client/screen/circle_avatar.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class UserSearchResPage extends StatelessWidget {
  List<User> users;

  UserSearchResPage(this.users, {super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
        itemCount: users.length,
        shrinkWrap: true,
        itemBuilder: (c, i) {
          User user = users[i];
          return Padding(
            padding: const EdgeInsets.all(8.0),
            child: GestureDetector(
              child: Container(
                // height: 60,
                decoration: BoxDecoration(
                  color: Get.theme.focusColor,
                  border: Border.all(color: Get.theme.cardColor),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Avatar(
                        users[i].username,
                        r: 40,
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            user.name ?? user.username,
                            style: const TextStyle(
                                fontWeight: FontWeight.w500, fontSize: 19),
                          ),
                          SizedBox(
                            width: MediaQuery.of(context).size.width / 2,
                            child: Text(
                              user.info ?? "",
                              overflow: TextOverflow.clip,
                              maxLines: 3,
                            ),
                          ),
                        ],
                      ),
                      IconButton(
                          onPressed: () {
                            Get.to(() => ChatPage(chatId: user.userId));
                          },
                          icon: const Icon(Icons.chat))
                    ],
                  ),
                ),
              ),
            ),
          );
        });
  }
}
