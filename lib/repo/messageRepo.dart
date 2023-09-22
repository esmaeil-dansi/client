import 'dart:io';

import 'package:dog_datting_client/dao/ChatDao.dart';
import 'package:dog_datting_client/dao/CommentDao.dart';
import 'package:dog_datting_client/dao/MessageDao.dart';
import 'package:dog_datting_client/db/Chat.dart';
import 'package:dog_datting_client/db/Comment.dart';
import 'package:dog_datting_client/db/Message.dart';
import 'package:dog_datting_client/db/MessageType.dart';
import 'package:dog_datting_client/repo/AccountRepo.dart';
import 'package:dog_datting_client/repo/fileRepo.dart';
import 'package:dog_datting_client/services/messageService.dart';
import 'package:chatview/chatview.dart' as cv;
import 'package:get_it/get_it.dart';

class MessageRepo {
  final _messageService = GetIt.I.get<MessageService>();
  final _messageDao = GetIt.I.get<MessageDao>();
  final _accountRepo = GetIt.I.get<AccountRepo>();
  final _commentDao = GetIt.I.get<CommentDao>();
  final _fileRepo = GetIt.I.get<FileRepo>();
  final _chatDao = GetIt.I.get<ChatDao>();

  void startConnection() {
    _messageService.startConnection();
  }

  void fetchMessage(String chatId) async {
    Chat chat = await _chatDao.getChat(chatId) ??
        Chat(chatId: chatId, lastMessage: "", name: "", lastTime: 0);
    var last = await _messageService.fetchMessages(chatId, chat.lastMessageId);
    chat.lastMessageId = last;
    _chatDao.saveChat(chat);
  }

  String _getPacketId(String chatId) =>
      DateTime.timestamp().millisecondsSinceEpoch.toString() + chatId;

  Future<void> sendMessage(
      {required String chatId,
      required String text,
      required cv.MessageType type}) async {
    _chatDao.saveChat(Chat(
        chatId: chatId,
        lastMessage: type == cv.MessageType.text ? text : "file",
        name: "",
        lastTime: DateTime.now().millisecondsSinceEpoch));

    switch (type) {
      case cv.MessageType.text:
        sendTextMessage(chatId: chatId, text: text);
        break;
      case cv.MessageType.image:
        sendImageMessage(chatId: chatId, path: text);
        break;
      case cv.MessageType.voice:
        sendVoiceMessage(chatId: chatId, path: text);
      default:
    }
  }

  Future<void> sendVoiceMessage(
      {required String chatId, required String path}) async {
    Message message = Message(
        packetId: _getPacketId(chatId),
        from: _accountRepo.currentUserId,
        to: chatId,
        body: path,
        time: DateTime.now().millisecondsSinceEpoch,
        chatId: chatId,
        type: MessageType.VOICE);
    _messageDao.save(message);
    var res = await _fileRepo.uploadMessageFile(path);
    if (res != null) {
      message.body = "http://85.214.33.87:8090/getFile/$res";
      _messageService.sendMessage(message);
    }
  }

  Future<void> sendImageMessage(
      {required String chatId, required String path}) async {
    Message message = Message(
        packetId: _getPacketId(chatId),
        from: _accountRepo.currentUserId,
        to: chatId,
        body: path,
        time: DateTime.now().millisecondsSinceEpoch,
        chatId: chatId,
        type: MessageType.IMAGE);
    _messageDao.save(message);
    var res = await _fileRepo.uploadMessageFile(path);
    if (res != null) {
      message.body = res;
      _messageService.sendMessage(message);
    }
  }

  Future<void> sendTextMessage(
      {required String chatId, required String text}) async {
    Message message = Message(
        packetId: _getPacketId(chatId),
        from: _accountRepo.currentUserId,
        to: chatId,
        body: text,
        time: DateTime.now().millisecondsSinceEpoch,
        chatId: chatId,
        type: MessageType.TEXT);
    _messageDao.save(message);
    _messageService.sendMessage(message);
  }

  Future<void> sendComments(
      {required String text, required String postId}) async {
    Comment comment = Comment(
        commentId: _getPacketId(postId),
        body: text,
        time: DateTime.now().millisecondsSinceEpoch,
        postId: postId,
        from: _accountRepo.currentUserId);
    _commentDao.save(comment);
    _messageService.sendComment(comment);
  }

  Stream<List<cv.Message>?> watchMessage(String chatId) {
    return _messageDao
        .watch(chatId)
        .map((event) => event.map((e) => _convertMessage(e)).toList());
  }

  Stream<List<cv.Message>?> watchComments(String postId) {
    return _commentDao
        .watchComments(postId)
        .map((event) => event.map((e) => _convertComments(e)).toList());
  }

  cv.MessageStatus _getMessageStatus(Message message) {
    if (message.id == 0) {
      return cv.MessageStatus.pending;
    } else if (message.isSeen) {
      return cv.MessageStatus.read;
    }
    return cv.MessageStatus.delivered;
  }

  cv.Message _convertMessage(Message message) {
    switch (message.type) {
      case MessageType.IMAGE:
        return cv.Message(
            createdAt: DateTime.fromMillisecondsSinceEpoch(message.time),
            message: message.body,
            sendBy: message.from,
            messageType: cv.MessageType.image,
            id: message.packetId,
            status: _getMessageStatus(message));
      case MessageType.VOICE:
        return cv.Message(
            createdAt: DateTime.fromMillisecondsSinceEpoch(message.time),
            message: message.body,
            sendBy: message.from,
            messageType: cv.MessageType.text,
            id: message.packetId,
            status: _getMessageStatus(message));

      case MessageType.LOCATION:
      case MessageType.TEXT:
        return cv.Message(
            createdAt: DateTime.fromMillisecondsSinceEpoch(message.time),
            message: message.body,
            sendBy: message.from,
            messageType: cv.MessageType.text,
            id: message.packetId,
            status: _getMessageStatus(message));
    }
  }

  cv.Message _convertComments(Comment comment) {
    return cv.Message(
        createdAt: DateTime.fromMillisecondsSinceEpoch(comment.time),
        message: comment.body,
        sendBy: comment.from,
        messageType: cv.MessageType.text,
        id: comment.commentId,
        status: cv.MessageStatus.read);
  }

  Future<void> fetchChats() => _messageService.fetchChats();
}
