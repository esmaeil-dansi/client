import 'dart:convert';

import 'package:dog_datting_client/dao/ChatDao.dart';
import 'package:dog_datting_client/dao/CommentDao.dart';
import 'package:dog_datting_client/dao/MessageDao.dart';
import 'package:dog_datting_client/db/Chat.dart';
import 'package:dog_datting_client/db/Comment.dart';
import 'package:dog_datting_client/db/Message.dart';
import 'package:dog_datting_client/models/Message.dart' as M;
import 'package:dog_datting_client/repo/AccountRepo.dart';
import 'package:dog_datting_client/services/HttpService.dart';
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
  final _httpService = GetIt.I.get<HttpService>();

  void startConnection() {
    _client = StompClient(
      config: StompConfig(
          url: 'ws://85.214.33.87:8090/ws',
          reconnectDelay: Duration(seconds: 1),
          onConnect: (_) {
            _startListener();
          }),
    );
    _client.activate();
  }

  void startListenerOnComment(String postId) {
    _commentClient = StompClient(
      config: StompConfig(
          url: 'ws://85.214.33.87:8090/ws',
          onConnect: (_) {
            _startPostCommentListener(postId);
          }),
    );
    _commentClient?.activate();
  }

  void sendMessage(Message message) {
    try {
      _client.send(
        destination: '/app/private-message',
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

  Future<void> fetchComments(String postId) async {
    var res = await _httpService.get('/fetchComments/${postId}');
    _saveComments(res.data);
  }

  void _saveComments(dynamic data) {
    List<dynamic> comments = data as List<dynamic>;

    for (var element in comments) {
      Comment comment = Comment(
          commentId: element["commentId"],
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
          chatId: element["chatId"] as String,
          name: element["name"] ?? '',
          lastTime: element["lastTime"] as int,
          lastMessage: element["lastMessage"] as String,
        );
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
          print(_.body);
          try {
            var packet = M.Packet.fromJson(jsonDecode(_.body!));
            if (packet.ack != null) {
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
            }
          } catch (e) {
            print(e);
          }
        });
  }

  void disposeCommentListener() => _commentClient?.deactivate();

  void _startPostCommentListener(String postId) {
    _commentClient?.subscribe(
        destination: '/user/$postId/comment',
        callback: (_) async {
          var packet = M.Packet.fromJson(json.decode(_.body!));
          if (packet.comment != null) {
            _commentDao.save(packet.comment!.toDBComment());
          }
        });
  }
}
