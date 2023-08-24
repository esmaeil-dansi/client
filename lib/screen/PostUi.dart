import 'dart:io';

import 'package:dog_datting_client/db/Post.dart';
import 'package:dog_datting_client/repo/fileRepo.dart';
import 'package:dog_datting_client/screen/UserPage.dart';
import 'package:flutter/cupertino.dart';
import 'package:dog_datting_client/screen/ChatPage.dart';
import 'package:dog_datting_client/screen/CommentsPage.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:flutter_image_slideshow/flutter_image_slideshow.dart';
import 'package:shimmer/shimmer.dart';

import 'CircleAvatr.dart';

class PostUi extends StatelessWidget {
  final Post post;
  final bool showSendMessage;

  PostUi({super.key, required this.post, this.showSendMessage = false});

  var _fileRepo = GetIt.I.get<FileRepo>();

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.black12,
      child: Padding(
        padding:
            const EdgeInsets.only(top: 30, bottom: 30, left: 30, right: 30),
        child: Column(
          // crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Stack(
              children: [
                Padding(
                  padding: const EdgeInsets.only(bottom: 20),
                  child: post.fileUuids.isNotEmpty
                      ? ImageSlideshow(
                          autoPlayInterval: 4000,
                          isLoop: true,
                          children: post.fileUuids
                              .map((e) => ClipRRect(
                                  borderRadius: BorderRadius.circular(12),
                                  child: FutureBuilder<File?>(
                                    future: _fileRepo.getFile(e),
                                    builder: (c, f) {
                                      if (f.hasData && f.data != null) {
                                        return LimitedBox(
                                          maxWidth: 350,
                                          child: Image(
                                            image: Image.network("http://85.214.33.87:8090/download/511fb9fa-e2f7-4cc7-a44c-633a27a5230d_1674534060460.jpg").image,
                                            fit: BoxFit.fill,
                                          ),
                                        );
                                      }
                                      return _buildLoader();
                                    },
                                  )))
                              .toList(),
                        )
                      : _buildLoader(),
                ),
                Positioned(
                    left: 10,
                    bottom: 0,
                    child: SizedBox(
                      width: 50,
                      height: 50,
                      child: Container(
                          decoration: BoxDecoration(
                              border: Border.all(
                                  color: Colors.lightGreenAccent, width: 3),
                              borderRadius: BorderRadius.circular(50)),
                          child: GestureDetector(
                            child: Avatar(post.ownerId),
                            onTap: () => Navigator.of(context).push(
                                MaterialPageRoute(
                                    builder: (c) =>
                                        UserPage(userId: post.ownerId))),
                          )),
                    )),
                Padding(
                    padding: EdgeInsets.only(left: 5, top: 5),
                    child: IconButton(
                      icon: Icon(Icons.favorite_border),
                      onPressed: () {},
                    )),
              ],
            ),
            Stack(
              children: [
                const Padding(
                  padding: EdgeInsets.only(left: 16),
                  child: Row(
                    children: [
                      Icon(Icons.location_on),
                      Text("location"),
                    ],
                  ),
                ),
                Center(child: Text(post.description)),
                Align(
                  alignment: Alignment.bottomRight,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      IconButton(
                        icon: const Icon(CupertinoIcons.chat_bubble_2),
                        onPressed: () {
                          Navigator.of(context).push(MaterialPageRoute(
                              builder: (c) => CommentsPage(postId: "")));
                        },
                      ),
                      if (showSendMessage)
                        IconButton(
                          icon: const Icon(
                            CupertinoIcons.conversation_bubble,
                            size: 20,
                          ),
                          onPressed: () {
                            Navigator.of(context).push(MaterialPageRoute(
                                builder: (c) =>
                                    ChatPage(chatId: post.ownerId)));
                          },
                        ),
                    ],
                  ),
                )
              ],
            )
          ],
        ),
      ),
    );
  }

  Widget _buildLoader() {
    return Shimmer.fromColors(
      baseColor: Colors.blueGrey,
      highlightColor: Colors.blueGrey.shade100,
      child: Container(
        decoration: BoxDecoration(
            color: Colors.blueGrey, borderRadius: BorderRadius.circular(15)),
        width: 350.0,
        height: 200.0,
        child: SizedBox(
          width: 350.0,
          height: 200.0,
        ),
      ),
    );
  }
}
