import 'package:dog_datting_client/repo/account_repo.dart';
import 'package:dog_datting_client/repo/user_repo.dart';
import 'package:dog_datting_client/repo/message_repo.dart';
import 'package:dog_datting_client/screen/circle_avatar.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:chatview/chatview.dart' as cv;

import 'package:rxdart/rxdart.dart';
import 'package:get/get.dart';

class ChatPage extends StatefulWidget {
  final String chatId;

  const ChatPage({super.key, required this.chatId});

  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  final _messageRepo = GetIt.I.get<MessageRepo>();
  final _accountRepo = GetIt.I.get<AccountRepo>();
  final _userRepo = GetIt.I.get<UserRepo>();

  final _isBlock = false.obs;

  final BehaviorSubject<cv.ChatController?> _chatController =
      BehaviorSubject.seeded(null);

  List<cv.Message> messageList = [];

  ScrollController scrollController = ScrollController();

  @override
  void initState() {
    _isBlock.value = _accountRepo.isBlock(widget.chatId);
    _messageRepo.fetchMessage(widget.chatId);
    _chatController.add(cv.ChatController(
      initialMessageList: messageList,
      scrollController: scrollController,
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
        actions: <Widget>[
          PopupMenuButton<int>(
            onSelected: (item) async {
              if (_isBlock.isTrue) {
                var res = await _accountRepo.unBlock(widget.chatId);
                if (res) {
                  _isBlock.value = false;
                }
              } else {
                var res = await _accountRepo.block(widget.chatId);
                if (res) {
                  _isBlock.value = true;
                }
              }
            },
            itemBuilder: (context) => [
              PopupMenuItem<int>(
                  value: 0,
                  child: Obx(() =>
                      _isBlock.value ? Text('unBlock'.tr) : Text("block".tr))),
            ],
          ),
        ],
        title: Row(
          children: [
            Avatar(
              widget.chatId,
              r: 25,
            ),
            const SizedBox(
              width: 10,
            ),
            FutureBuilder<String?>(
                future: _userRepo.getName(widget.chatId),
                builder: (c, n) {
                  if (n.hasData && n.data != null) {
                    return Text(n.data!);
                  }
                  return const SizedBox.shrink();
                })
            // Text(widget.chatId),
          ],
        ),
      ),
      body: StreamBuilder<cv.ChatController?>(
          stream: _chatController,
          builder: (context, snapshot) {
            if (snapshot.hasData && snapshot.data != null) {
              return cv.ChatView(
                chatBubbleConfig: const cv.ChatBubbleConfiguration(
                    outgoingChatBubbleConfig: cv.ChatBubble(),
                    inComingChatBubbleConfig: cv.ChatBubble(
                        color: Colors.indigo,
                        margin: EdgeInsets.fromLTRB(0, 0, 0, 0),
                        padding:
                            EdgeInsets.symmetric(horizontal: 8, vertical: 5))),
                isLastPage: true,
                loadingWidget: Text("loading".tr),
                currentUser:
                    cv.ChatUser(id: _accountRepo.currentUserId, name: ''),
                loadMoreData: () async {
                  if (kDebugMode) {
                    print("----------------");
                  }
                },

                sendMessageConfig: cv.SendMessageConfiguration(
                    defaultSendButtonColor: Colors.white,
                    replyTitleColor: Colors.black,
                    sendButtonIcon: const Padding(
                      padding: EdgeInsets.only(right: 5),
                      child: Icon(
                        CupertinoIcons.paperplane_fill,
                      ),
                    ),
                    closeIconColor: Colors.black,
                    allowRecordingVoice: false,
                    voiceRecordingConfiguration:
                        const cv.VoiceRecordingConfiguration(
                            waveStyle: cv.WaveStyle()),
                    textFieldConfig: const cv.TextFieldConfiguration(
                        hintStyle: TextStyle(color: Colors.black),
                        textStyle: TextStyle(color: Colors.black)),
                    textFieldBackgroundColor: Colors.indigo.shade400),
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
