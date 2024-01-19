import 'package:dog_datting_client/db/Post.dart';
import 'package:dog_datting_client/repo/post_repo.dart';
import 'package:dog_datting_client/screen/chat_page.dart';
import 'package:dog_datting_client/screen/circle_avatar.dart';
import 'package:dog_datting_client/screen/post/post_ui.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_it/get_it.dart';

class UserPage extends StatefulWidget {
  final String userId;

  @override
  State<UserPage> createState() => _UserPageState();

  const UserPage({super.key, required this.userId});
}

class _UserPageState extends State<UserPage> {
  final _postRepo = GetIt.I.get<PostRepo>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: const EdgeInsets.only(top: 30),
        child: Column(
          children: [
            Center(child: Avatar(widget.userId, r: 65)),
            Padding(
              padding: const EdgeInsets.all(25),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white70,
                    side: const BorderSide(color: Colors.black)),
                onPressed: () {
                  Navigator.of(context).push(MaterialPageRoute(
                      builder: (c) => ChatPage(chatId: widget.userId)));
                },
                child:  Text(
                  "send_message".tr,
                  style: const TextStyle(color: Colors.black),
                ),
              ),
            ),
            Expanded(
              child: FutureBuilder<List<Post>>(
                  future: _postRepo.getUserPosts(widget.userId),
                  builder: (c, ps) {
                    if (ps.hasData && ps.data != null) {
                      return ListView.builder(
                          itemCount: ps.data!.length,
                          itemBuilder: (c, i) => PostUi(post: ps.data![i],showAvatar: false,));
                    }
                    return CircularProgressIndicator(
                      color: Colors.green,
                    );
                  }),
            )
          ],
        ),
      ),

    );
  }
}
