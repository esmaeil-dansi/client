import 'package:dog_datting_client/db/Message.dart' as DB;
import 'package:dog_datting_client/db/MessageType.dart';
import 'package:dog_datting_client/db/Comment.dart' as DBC;
import 'package:dog_datting_client/db/Notifications.dart';

class Seen {
  int messageId;
  String chatId;
  String packetId;

  Seen({required this.messageId, required this.chatId, required this.packetId});

  Map<String, dynamic> toJson() =>
      {'messageId': messageId, 'chatId': chatId, 'packetId': packetId};

  static Seen? fromJson(dynamic json) {
    try {
      return Seen(
          messageId: json["messageId"] as int,
          chatId: json["chatId"],
          packetId: json["packetId"]);
    } catch (_) {
      return null;
    }
  }
}

class Ack {
  String packetId;
  String chatId;
  int id;

  Ack({required this.packetId, required this.chatId, required this.id});

  static Ack? fromJson(dynamic json) {
    try {
      return Ack(
        chatId: json["chatId"],
        packetId: json["packetId"],
        id: json["id"],
      );
    } catch (_) {
      return null;
    }
  }

  Map<String, dynamic> toJson() =>
      {'chatId': chatId, 'id': id, 'packetId': packetId};
}

class Message {
  String from;
  String to;
  String packetId;
  String messageType;
  String body;
  int id;
  bool isSeen;
  int time;

  Message(
      {required this.from,
      required this.to,
      required this.packetId,
      required this.messageType,
      required this.body,
      required this.time,
      this.isSeen = false,
      this.id = 0});

  Map<String, dynamic> toJson() => {
        'packetId': packetId,
        'from': from,
        'to': to,
        'type': messageType,
        'body': body
      };

  static Message? fromJson(dynamic json) {
    try {
      return Message(
          from: json["from"] as String,
          to: json["to"] as String,
          packetId: json["packetId"] as String,
          messageType: json["type"],
          body: json["body"],
          time: json["time"] as int,
          id: json["id"] as int,
          isSeen: json["seen"]);
    } catch (e) {
      return null;
    }
  }

  DB.Message toDBMessage() => DB.Message(
        chatId: from,
        to: to,
        from: from,
        packetId: packetId,
        type: getType(messageType),
        body: body,
        id: id,
        time: time,
        isSeen: isSeen,
      );
}

class Comment {
  String from;
  String commentId;
  String body;
  int time;
  String postId;

  Comment(
      {required this.from,
      required this.commentId,
      required this.body,
      required this.time,
      required this.postId});

  Map<String, dynamic> toJson() => {
        'postId': postId,
        'from': from,
        'commentId': commentId,
        'time': time,
        'body': body
      };

  static Comment? fromJson(dynamic json) {
    try {
      return Comment(
        from: json["from"],
        postId: json["postId"],
        commentId: json["commentId"],
        body: json["body"],
        time: json["time"],
      );
    } catch (_) {
      return null;
    }
  }

  DBC.Comment toDBComment() => DBC.Comment(
        postId: postId,
        from: from,
        commentId: commentId,
        body: body,
        time: time,
      );
}

MessageType getType(String type) {
  if (type == 'TEXT') {
    return MessageType.TEXT;
  } else if (type == 'IMAGE') {
    return MessageType.IMAGE;
  } else if (type == 'VOICE') {
    return MessageType.VOICE;
  }
  return MessageType.TEXT;
}

class Packet {
  Message? message;
  Seen? seen;
  Ack? ack;
  Comment? comment;
  Notifications? notifications;

  Packet({this.message, this.seen, this.ack, this.comment, this.notifications});

  static Packet fromJson(dynamic json) {
    return Packet(
        message: Message.fromJson(json["message"]),
        seen: Seen.fromJson(json["seen"]),
        ack: Ack.fromJson(json["ack"]),
        notifications: Notifications.fromJsom(json["notification"]),
        comment: Comment.fromJson(json["comment"]));
  }

  Map<String, dynamic> toJson() => {
        'message': message?.toJson(),
        'seen': seen?.toJson(),
        'ack': ack?.toJson(),
        'comment': comment?.toJson()
      };
}
