import 'package:dog_datting_client/repo/AccountRepo.dart';
import 'package:dog_datting_client/repo/messageRepo.dart';
import 'package:dog_datting_client/screen/CircleAvatr.dart';
import 'package:dog_datting_client/services/messageService.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:chatview/chatview.dart' as cv;

import 'package:rxdart/rxdart.dart';

class ChatPage extends StatefulWidget {
  final String chatId;

  const ChatPage({super.key, required this.chatId});

  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  final _messageRepo = GetIt.I.get<MessageRepo>();
  final _accountRepo = GetIt.I.get<AccountRepo>();
  final _messageService = GetIt.I.get<MessageService>();

  final BehaviorSubject<cv.ChatController?> _chatController =
      BehaviorSubject.seeded(null);

  List<cv.Message> messageList = [];

  @override
  void initState() {
    _chatController.add(cv.ChatController(
      initialMessageList: messageList,
      scrollController: ScrollController(),
      chatUsers: [
        cv.ChatUser(id: widget.chatId, name: ''),
        cv.ChatUser(id: _accountRepo.currentUserId, name: '')
      ],
    ));
    _messageRepo.watchMessage(widget.chatId).listen((event) {
      if (event != null) {
        messageList.clear();
        messageList.addAll(event);
        _chatController.add(cv.ChatController(
          initialMessageList: messageList,
          scrollController: ScrollController(),
          chatUsers: [
            cv.ChatUser(id: widget.chatId, name: ''),
            cv.ChatUser(id: _accountRepo.currentUserId, name: '')
          ],
        ));
      }
    });

    super.initState();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.indigo,
        title: Row(
          children: [
            Avatar(
              widget.chatId,
              r: 25,
            ),
            const SizedBox(
              width: 10,
            ),
            // Text(widget.chatId),
          ],
        ),
      ),
      body: StreamBuilder<cv.ChatController?>(
          stream: _chatController,
          builder: (context, snapshot) {
            if (snapshot.hasData && snapshot.data != null) {
              return cv.ChatView(
                currentUser:
                    cv.ChatUser(id: _accountRepo.currentUserId, name: ''),
                sendMessageConfig: const cv.SendMessageConfiguration(
                    defaultSendButtonColor: Colors.indigo,
                    replyTitleColor: Colors.black,
                    closeIconColor: Colors.black,
                    textFieldConfig: cv.TextFieldConfiguration(
                        hintStyle: TextStyle(color: Colors.black),
                        textStyle: TextStyle(color: Colors.black)),
                    textFieldBackgroundColor: Colors.blueGrey),
                profileCircleConfig:
                    const cv.ProfileCircleConfiguration(circleRadius: 0),
                chatController: snapshot.data!,
                onSendTap: (text, _, type) {
                  _messageRepo.sendMessage(
                      chatId: widget.chatId, text: text, type: type);
                },
                chatViewState: cv.ChatViewState.hasMessages,
                messageConfig: cv.MessageConfiguration(
                    imageMessageConfig: cv.ImageMessageConfiguration(
                        shareIconConfig: cv.ShareIconConfiguration(
                            icon: const SizedBox
                                .shrink()))), // Add this state once data is available.
              );
            }
            return const SizedBox.shrink();
          }));
}
