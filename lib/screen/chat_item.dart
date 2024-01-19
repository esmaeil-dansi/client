import 'package:dog_datting_client/db/Chat.dart';
import 'package:dog_datting_client/screen/circle_avatar.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class ChatItem extends StatelessWidget {
  final Chat chat;

  const ChatItem({super.key, required this.chat});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
          borderRadius: const BorderRadius.all(Radius.circular(10)),
          color: Theme.of(context)
              .primaryColor
              .withOpacity(0.4)
              .withBlue(100)
              .withGreen(150)
              .withRed(150)),
      child: Row(
        children: [
          Avatar(
            chat.chatId,
            r: 40,
          ),
          Column(
            children: [Text(chat.lastMessage), Text(chat.name)],
          )
        ],
      ),
    );
  }
}
