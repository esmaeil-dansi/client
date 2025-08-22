import 'dart:convert';

import 'package:dog_datting_client/dao/ChatDao.dart';
import 'package:dog_datting_client/dao/CommentDao.dart';
import 'package:dog_datting_client/dao/MessageDao.dart';
import 'package:dog_datting_client/dao/PostDao.dart';
import 'package:dog_datting_client/dao/UserDao.dart';
import 'package:dog_datting_client/db/Chat.dart';
import 'package:dog_datting_client/db/Comment.dart';
import 'package:dog_datting_client/db/Message.dart';
import 'package:dog_datting_client/db/MessageType.dart';
import 'package:dog_datting_client/models/Message.dart' as M;
import 'package:dog_datting_client/repo/account_repo.dart';
import 'package:dog_datting_client/services/http_service.dart';
import 'package:dog_datting_client/services/notification_service.dart';
import 'package:stomp_dart_client/stomp.dart';
import 'package:stomp_dart_client/stomp_config.dart';
import 'package:get_it/get_it.dart';

class MessageService {
  late StompClient _client;
  StompClient? _commentClient;

  final _accountRepo = GetIt.I.get<AccountRepo>();
  final _messageDao = GetIt.I.get<MessageDao>();
  final _commentDao = GetIt.I.get<CommentDao>();
  final _chatDao = GetIt.I.get<ChatDao>();
  final _postDao = GetIt.I.get<PostDao>();
  final _httpService = GetIt.I.get<HttpService>();
  final _notificationService = GetIt.I.get<NotificationService>();


  final Map<String, Message> _pendingMessages = {};

  void startConnection() {
    _client = StompClient(
      config: StompConfig(
        url: 'ws://85.214.33.87:8090/ws',
        reconnectDelay: const Duration(milliseconds: 2000),
        onDisconnect: (_) {
          print(_);
          print("onDisconnect");
          // _client.deactivate();
        },
        onStompError: (_) {
          print(_);
          // _client.deactivate();
          print("onStompError");
        },
        onWebSocketError: (_) {
          print(_);

          // _client.deactivate();
          print("onWebSocketError");
        },
        onWebSocketDone: () {
          // _client.deactivate();
          print("onWebSocketDone");
        },
        onConnect: (_) {
          print("onConnect000000000000000000000000");
          _sendPendingMessage();
          _startListener();
        },
        stompConnectHeaders: {
          "Authorization": GetIt.I.get<AccountRepo>().accessToken
        },
        webSocketConnectHeaders: {
          "Authorization": GetIt.I.get<AccountRepo>().accessToken
        },
      ),
    );
    _client.activate();
  }

  void _sendPendingMessage() async {
    _pendingMessages.values.forEach((element) {
      sendMessage(element);
    });
  }

  void startListenerOnComment(int postId) {
    _commentClient = StompClient(
      config: StompConfig(
        url: 'ws://85.214.33.87:8090/ws',
        onConnect: (_) {
          _startPostCommentListener(postId);
        },
        stompConnectHeaders: {
          "Authorization": GetIt.I.get<AccountRepo>().accessToken
        },
        webSocketConnectHeaders: {
          "Authorization": GetIt.I.get<AccountRepo>().accessToken
        },
      ),
    );
    _commentClient?.activate();
  }

  void sendMessage(Message message) {
    try {
      _client.send(
        destination: '/app/private-message',
        headers: {"Authorization": GetIt.I.get<AccountRepo>().accessToken},
        body: jsonEncode(M.Packet(
            message: M.Message(
                from: message.from,
                to: message.to,
                time: message.time,
                packetId: message.packetId,
                messageType: message.type.name,
                body: message.body))),
      );
    } catch (e) {
      print(e.toString());
    }
  }

  void sendComment(Comment comment) {
    try {
      _client.send(
        destination: '/app/private-message',
        headers: {"Authorization": GetIt.I.get<AccountRepo>().accessToken},
        body: jsonEncode(M.Packet(
            comment: M.Comment(
                from: comment.from,
                postId: comment.postId,
                time: comment.time,
                commentId: comment.commentId,
                body: comment.body))),
      );
    } catch (e) {
      print(e.toString());
    }
  }

  void sendSeen(Message message) {
    _client.send(
      destination: '/app/private-message',
      headers: {"Authorization": GetIt.I.get<AccountRepo>().accessToken},
      body: jsonEncode(M.Packet(
          message: M.Message(
              from: message.from,
              to: message.to,
              time: message.time,
              packetId: message.packetId,
              messageType: message.type.name,
              body: message.body))),
    );
  }

  Future<void> fetchComments(int postId) async {
    var res = await _httpService.get('/fetchComments/$postId');
    _saveComments(res.data);
  }

  Future<int> fetchMessages(String chatId, int lastMessageId) async {
    try {
      var res = await _httpService
          .get('/fetchMessages/${_accountRepo.currentUserId}/$chatId/0');
      List<dynamic> messages = res.data;
      for (var element in messages) {
        print(element["from"]);
        try {
          _messageDao.save(Message(
              packetId: element["packetId"],
              from: element["from"],
              to: element["to"],
              id: element["id"] as int,
              body: element["body"],
              isSeen: element["seen"] as bool,
              chatId: chatId,
              time: element["time"] as int,
              type: MessageType.values
                  .where((e) => e.name == element["type"])
                  .first));
        } catch (e) {
          print(e.toString());
        }
      }
      if (messages.isNotEmpty) {
        return messages[0]["id"] as int;
      }
      return lastMessageId;
    } catch (e) {
      print(e.toString());
    }
    return lastMessageId;
  }

  void _saveComments(dynamic data) {
    List<dynamic> comments = data as List<dynamic>;

    for (var element in comments) {
      Comment comment = Comment(
          commentId: "",
          body: element["body"],
          postId: element["postId"],
          from: element["from"],
          time: element["time"] as int);
      _commentDao.save(comment);
    }
  }

  Future<void> fetchChats() async {
    var res =
        await _httpService.get('/fetchChats/${_accountRepo.currentUserId}');
    _saveChats(res.data);
  }

  void _saveChats(dynamic data) {
    try {
      List<dynamic> chats = data as List<dynamic>;

      for (var element in chats) {
        Chat chat = Chat(
            chatId: element["userId"] as String,
            name: element["name"] ?? '',
            lastTime: element["lastTime"] as int,
            lastMessage: element["message"],
            lastMessageId: element["lastMessageId"]);
        _chatDao.saveChat(chat);
      }
    } catch (e) {
      print(e.toString());
    }
  }

  void _startListener() async {
    _client.subscribe(
        destination: '/user/${_accountRepo.currentUserId}/private',
        callback: (_) async {
          try {
            var packet = M.Packet.fromJson(jsonDecode(_.body!));
            if (packet.ack != null) {
              _pendingMessages.remove(packet.ack!.packetId);
              var msg = await _messageDao.getMessage(
                  packet.ack!.packetId, packet.ack!.chatId);
              if (msg != null) {
                msg.id = packet.ack!.id;
                _messageDao.save(msg);
              }
            } else if (packet.seen != null) {
              var msg = await _messageDao.getMessage(
                  packet.seen!.packetId, packet.seen!.chatId);
              if (msg != null) {
                msg.isSeen = true;
                _messageDao.save(msg);
              }
            } else if (packet.message != null) {
              _messageDao.save(packet.message!.toDBMessage());
              _notificationService.showNotificationWithActions(
                  title: packet.message!.messageType.toLowerCase(),
                  text: packet.message!.body);
            } else if (packet.notifications != null) {
              GetIt.I.get<UserDao>().saveNotification(packet.notifications!);
              // _notificationService.showNotificationWithActions(
              //     title: packet.notifications!.post.type.name.toLowerCase(),
              //     text: packet.notifications!.post.description);
            }
          } catch (e) {
            print(e);
          }
        });
  }


  void disposeCommentListener() => _commentClient?.deactivate();

  void _startPostCommentListener(int postId) {
    _commentClient?.subscribe(
        destination: '/user/$postId/comment',
        callback: (_) async {
          var packet = M.Packet.fromJson(json.decode(_.body!));
          if (packet.comment != null) {
            _commentDao.save(packet.comment!.toDBComment());
          }
        });
  }

  Future<void> _updatePostCommentCount(String postId) async {
    var post = await _postDao.getById(postId);
    if (post != null) {
      post.commentCount++;
      _postDao.save(post);
    }
  }
}
