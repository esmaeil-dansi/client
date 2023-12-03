import 'package:dog_datting_client/db/Post.dart';
import 'package:dog_datting_client/repo/account_repo.dart';
import 'package:dog_datting_client/repo/post_repo.dart';
import 'package:dog_datting_client/screen/UserPage.dart';
import 'package:dog_datting_client/screen/shared/ImageUI.dart';
import 'package:dog_datting_client/screen/shared/loader.dart';
import 'package:dog_datting_client/utils/locationUtils.dart';
import 'package:flutter/cupertino.dart';
import 'package:dog_datting_client/screen/ChatPage.dart';
import 'package:dog_datting_client/screen/CommentsPage.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:flutter_image_slideshow/flutter_image_slideshow.dart';
import 'package:get/get.dart';
import '../CircleAvatar.dart';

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

  final _postRepo = GetIt.I.get<PostRepo>();
  final _accountRepo = GetIt.I.get<AccountRepo>();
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
                            .map((e) => ImageUi(fileUid: e))
                            .toList(),
                      )
                    : buildLoader(),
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
              if (false)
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
                    Stack(
                      children: [
                        IconButton(
                          tooltip: "comment".tr,
                          icon: const Icon(CupertinoIcons.chat_bubble_2),
                          onPressed: () {
                            Navigator.of(context).push(MaterialPageRoute(
                                builder: (c) => CommentsPage(

                                    postId: post.postId!.toString())));
                          },
                        ),
                        Positioned(
                            right: 1,
                            top: 2,
                            child: Container(
                              width: 16,
                                height: 16,
                                decoration: BoxDecoration(
                                  color: Colors.white38,
                                    borderRadius: BorderRadius.circular(50)),
                                child: Center(child: Text(post.commentCount.toString()))))
                      ],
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
                    width: MediaQuery.of(context).size.width * 2 / 3,
                    child: Text(
                      post.topics.join(","),
                      style: const TextStyle(
                          fontSize: 16, fontWeight: FontWeight.w300),
                      overflow: TextOverflow.clip,
                    ),
                  ),
                Text("${"likes".tr}\t${post.likesCount.toString()}"),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: SizedBox(
              width: MediaQuery.of(context).size.width * 2 / 3,
              child: Text(
                post.description,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          )
        ],
      ),
    );
  }
}
