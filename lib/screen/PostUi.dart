import 'dart:io';

import 'package:dog_datting_client/dao/PostDao.dart';
import 'package:dog_datting_client/db/Post.dart';
import 'package:dog_datting_client/repo/fileRepo.dart';
import 'package:dog_datting_client/repo/postRepo.dart';
import 'package:dog_datting_client/screen/UserPage.dart';
import 'package:dog_datting_client/utils/locationUtils.dart';
import 'package:flutter/cupertino.dart';
import 'package:dog_datting_client/screen/ChatPage.dart';
import 'package:dog_datting_client/screen/CommentsPage.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:flutter_image_slideshow/flutter_image_slideshow.dart';
import 'package:shimmer/shimmer.dart';
import 'package:get/get.dart';
import 'CircleAvatar.dart';

class PostUi extends StatelessWidget {
  final Post post;
  final bool showSendMessage;
  final bool showFavorite;
  final bool showDelete;
  final bool showAvatar;
  final bool showComment;

  PostUi(
      {super.key,
      required this.post,
      this.showSendMessage = false,
      this.showDelete = false,
      this.showFavorite = true,
      this.showAvatar = true,
      this.showComment = true});

  final _fileRepo = GetIt.I.get<FileRepo>();
  final _postDao = GetIt.I.get<PostDao>();
  final _postRepo = GetIt.I.get<PostRepo>();
  final _locationUtils = GetIt.I.get<LocationUtils>();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 30, bottom: 30, left: 30, right: 30),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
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
                                          image: Image.file(f.data!).image,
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
              if (showAvatar)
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
              if (showDelete)
                Padding(
                    padding: const EdgeInsets.only(right: 5, top: 5),
                    child: IconButton(
                      icon: const Icon(
                        Icons.delete,
                        color: Colors.redAccent,
                      ),
                      onPressed: () {
                        _postRepo.deletePost(post);
                      },
                    )),
            ],
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  const Icon(
                    Icons.location_on,
                    color: Colors.green,
                  ),
                  FutureBuilder<String?>(
                      future: _locationUtils.getNameOfLocation(
                          longitude: post.location.lon,
                          latitude: post.location.lat),
                      builder: (context, snapshot) {
                        return Text(snapshot.hasData && snapshot.data != null
                            ? snapshot.data!
                            : "");
                      }),
                ],
              ),
              if (showComment)
                Row(
                  children: [
                    IconButton(
                      icon: Icon(
                        post.isFavorite
                            ? Icons.favorite
                            : Icons.favorite_border,
                        color: post.isFavorite ? Colors.redAccent : null,
                      ),
                      onPressed: () {
                        _postRepo.likePost(post);
                        // post.isFavorite = !post.isFavorite;
                        // _postDao.save(post);
                      },
                    ),
                    IconButton(
                      tooltip: "comment",
                      icon: const Icon(CupertinoIcons.chat_bubble_2),
                      onPressed: () {
                        Navigator.of(context).push(MaterialPageRoute(
                            builder: (c) =>
                                CommentsPage(postId: post.postId!.toString())));
                      },
                    ),
                    if (showSendMessage)
                      IconButton(
                        tooltip: "message",
                        icon: const Icon(
                          CupertinoIcons.conversation_bubble,
                          size: 20,
                        ),
                        onPressed: () {
                          Navigator.of(context).push(MaterialPageRoute(
                              builder: (c) => ChatPage(chatId: post.ownerId)));
                        },
                      ),
                  ],
                )
            ],
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (showComment)
                  SizedBox(
                    width: MediaQuery.of(context).size.width / 2,
                    child: Text(
                      post.description,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                Text("likes\t${post.likesCount.toString()}"),
              ],
            ),
          )
        ],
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
