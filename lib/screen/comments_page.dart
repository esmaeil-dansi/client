import 'package:dog_datting_client/dao/PostDao.dart';
import 'package:dog_datting_client/db/Post.dart';
import 'package:dog_datting_client/screen/post/post_ui.dart';
import 'package:dog_datting_client/services/message_service.dart';
import 'package:flutter/material.dart';
import 'package:dog_datting_client/repo/account_repo.dart';
import 'package:dog_datting_client/repo/message_repo.dart';
import 'package:get/get.dart';
import 'package:get_it/get_it.dart';
import 'package:chatview/chatview.dart' as cv;
import 'package:flutter_keyboard_visibility/flutter_keyboard_visibility.dart';
import 'package:rxdart/rxdart.dart';

class CommentsPage extends StatefulWidget {
  final Post post;

  const CommentsPage({super.key, required this.post});

  @override
  State<CommentsPage> createState() => _CommentsPageState();
}

class _CommentsPageState extends State<CommentsPage> {
  final _messageRepo = GetIt.I.get<MessageRepo>();
  final _accountRepo = GetIt.I.get<AccountRepo>();
  final _messageService = GetIt.I.get<MessageService>();
  final _postDao = GetIt.I.get<PostDao>();

  final BehaviorSubject<cv.ChatController?> _chatController =
      BehaviorSubject.seeded(null);

  List<cv.Message> messageList = [];

  final _keyboardIsOpen = false.obs;
  final keyboardVisibilityController = KeyboardVisibilityController();

  @override
  void dispose() {
    _messageService.disposeCommentListener();
    super.dispose();
  }

  @override
  void initState() {
    keyboardVisibilityController.onChange.listen((bool visible) {
      _keyboardIsOpen.value = visible;
    });
    _messageService.fetchComments(widget.post.postId!);
    _messageService.startListenerOnComment(widget.post.postId!);
    _chatController.add(cv.ChatController(
      initialMessageList: messageList,
      scrollController: ScrollController(),
      chatUsers: [],
    ));
    _messageRepo.watchComments(widget.post.postId!).listen((event) {
      if (event != null) {
        messageList.clear();
        messageList.addAll(event);
        _chatController.add(cv.ChatController(
            initialMessageList: messageList,
            scrollController: ScrollController(),
            chatUsers: event
                .map((e) => cv.ChatUser(id: e.sendBy, name: ""))
                .toList()));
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
            // CircleAvatar(
            //   maxRadius: 20,
            //   backgroundImage: Image.network(
            //           "https://media-cldnry.s-nbcnews.com/image/upload/t_fit-1240w,f_auto,q_auto:best/rockcms/2022-08/220805-domestic-cat-mjf-1540-382ba2.jpg")
            //       .image,
            // ),
            const SizedBox(
              width: 10,
            ),
            Text("comments".tr),
          ],
        ),
      ),
      body: Column(
        children: [
          Obx(() => !_keyboardIsOpen.value
              ? PostUi(post: widget.post)
              : SizedBox.shrink()),
          Expanded(
            child: StreamBuilder<cv.ChatController?>(
                stream: _chatController,
                builder: (context, snapshot) {
                  if (snapshot.hasData && snapshot.data != null) {
                    return cv.ChatView(
                      featureActiveConfig: const cv.FeatureActiveConfig(
                          lastSeenAgoBuilderVisibility: false),
                      chatBubbleConfig: const cv.ChatBubbleConfiguration(
                          outgoingChatBubbleConfig: cv.ChatBubble(),
                          inComingChatBubbleConfig: cv.ChatBubble(
                              color: Colors.indigo,
                              margin: EdgeInsets.fromLTRB(0, 0, 0, 0),
                              padding: EdgeInsets.symmetric(
                                  horizontal: 8, vertical: 5))),
                      currentUser:
                          cv.ChatUser(id: _accountRepo.currentUserId, name: ''),
                      sendMessageConfig: const cv.SendMessageConfiguration(
                          defaultSendButtonColor: Colors.indigo,
                          replyTitleColor: Colors.black,
                          closeIconColor: Colors.black,
                          allowRecordingVoice: false,
                          imagePickerIconsConfig:
                              cv.ImagePickerIconsConfiguration(
                                  galleryImagePickerIcon: SizedBox(
                                    width: 0,
                                    height: 0,
                                  ),
                                  cameraImagePickerIcon: SizedBox(
                                    width: 0,
                                    height: 0,
                                  )),
                          textFieldConfig: cv.TextFieldConfiguration(
                              hintStyle: TextStyle(color: Colors.black),
                              textStyle: TextStyle(color: Colors.black)),
                          textFieldBackgroundColor: Colors.blueGrey),
                      profileCircleConfig:
                          const cv.ProfileCircleConfiguration(circleRadius: 0),
                      chatController: snapshot.data!,
                      onSendTap: (text, _, type) async {
                        await _messageRepo.sendComments(
                            postId: widget.post.postId!, text: text);
                        widget.post.commentCount++;
                        await _postDao.save(widget.post);
                      },
                      chatViewState: cv.ChatViewState
                          .hasMessages, // Add this state once data is available.
                    );
                  }
                  return const SizedBox.shrink();
                }),
          ),
        ],
      ));
}
