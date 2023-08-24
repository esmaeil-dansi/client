import 'package:dog_datting_client/dao/ChatDao.dart';
import 'package:dog_datting_client/db/Chat.dart';
import 'package:dog_datting_client/repo/messageRepo.dart';
import 'package:flutter/material.dart';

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


  @override
  void initState() {
    super.initState();
    _messageRepo.fetchChats();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Chats"),
      ),
      body: Center(
        child: StreamBuilder<List<Chat>>(
          stream: _chatDao.watch(),
          builder: (c, chats) {
            if (chats.hasData && chats.data != null && chats.data!.isNotEmpty) {
              return ListView.builder(
                  itemCount: chats.data!.length, itemBuilder: (c, index) {

              });
            }
            return Text("Empty");
          },
        ),
      ),
    );
  }
}
