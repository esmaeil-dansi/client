import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:dog_datting_client/dao/AdvertisingDao.dart';
import 'package:dog_datting_client/dao/PostDao.dart';
import 'package:dog_datting_client/db/Advertising.dart';
import 'package:dog_datting_client/db/Post.dart';
import 'package:dog_datting_client/repo/UserRepo.dart';

import 'package:dog_datting_client/repo/postRepo.dart';
import 'package:dog_datting_client/screen/NewPostPage.dart';
import 'package:dog_datting_client/screen/PostUi.dart';
import 'package:dog_datting_client/screen/shared/ImageUI.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_image_slideshow/flutter_image_slideshow.dart';
import 'package:get_it/get_it.dart';
import 'package:get/get.dart';

class PostsPage extends StatefulWidget {
  const PostsPage({super.key});

  @override
  State<PostsPage> createState() => _PostsPageState();
}

class _PostsPageState extends State<PostsPage> {
  final _postRepo = GetIt.I.get<PostRepo>();
  final _postDao = GetIt.I.get<PostDao>();
  final _userRepo = GetIt.I.get<UserRepo>();
  final _advertisingDao = GetIt.I.get<AdvertisingDao>();
  final _textController = TextEditingController();
  final List<Post> _filteredPosts = <Post>[].obs;
  final List<Post> _posts = <Post>[];
  final _filterByInterests = false.obs;

  @override
  void initState() {
    _postRepo.fetchPosts();
    _postDao.watch().listen((event) {
      _posts.clear();
      _posts.addAll(event);
      _filteredPosts.clear();
      _filteredPosts.addAll(_posts);
    });

    _userRepo.fetchAdvertising();

    _textController.addListener(() {
      var q = _textController.text;
      _filteredPosts.clear();
      if (q.isEmpty) {
        _filteredPosts.addAll(_posts);
      } else {
        _filteredPosts
            .addAll(_posts.where((element) => element.description.contains(q)));
      }
    });
    _filterByInterests.listen((p0) async {
      if (p0) {
        var u = await _userRepo.getCurrentUser();
        if (u != null && u.interests != null && u.interests!.isNotEmpty) {
          var res = <Post>[];
          _filteredPosts.clear();
          for (var element in u.interests!) {
            res.addAll(_posts.where(
                (p) => p.topics.map((e) => e.trim()).contains(element.trim())));
          }
          _filteredPosts.addAll(res);
        }
      } else {
        _filteredPosts.clear();
        _filteredPosts.addAll(_posts);
      }
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
        floatingActionButton: Padding(
          padding: const EdgeInsets.all(3.0),
          child: FloatingActionButton(
              backgroundColor: Colors.green,
              child: const Icon(Icons.add),
              onPressed: () {
                Get.to(() => const NewPostPage(), transition: Transition.size);
              }),
        ),
        body: Stack(
          children: [
            Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.only(top: 10),
                    child: TextFormField(
                      controller: _textController,
                      decoration: InputDecoration(
                          label: Text("search".tr),
                          border: OutlineInputBorder(
                            borderSide:
                                const BorderSide(width: 3, color: Colors.red),
                            //<-- SEE HERE
                            borderRadius: BorderRadius.circular(50.0),
                          ),
                          prefixIcon: const Icon(Icons.search),
                          suffixIcon: Padding(
                            padding: const EdgeInsets.only(right: 10),
                            child: Obx(() => GestureDetector(
                                  onTap: () {
                                    _filterByInterests.update((val) {
                                      _filterByInterests.value =
                                          !_filterByInterests.value;
                                    });
                                  },
                                  child: Icon(!_filterByInterests.value
                                      ? Icons.favorite_border
                                      : Icons.favorite),
                                )),
                          )),
                    ),
                  ),
                ),
                Obx(() => Expanded(
                      child: ListView.separated(
                        itemCount: _filteredPosts.length,
                        itemBuilder: (c, index) => PostUi(
                          post: _filteredPosts[index],
                          showSendMessage: true,
                        ),
                        separatorBuilder: (BuildContext context, int index) {
                          return Divider(
                            thickness: 4,
                            height: 3,
                            color: Get.theme.dividerColor,
                          );
                        },
                      ),
                    )),
              ],
            ),
            StreamBuilder<List<Advertising>>(
                stream: _advertisingDao.watch(),
                builder: (context, snapshot) {
                  if (snapshot.hasData &&
                      snapshot.data != null &&
                      snapshot.data!.isNotEmpty) {
                    return Align(
                        alignment: Alignment.bottomCenter,
                        child: ImageSlideshow(
                          height: 150,
                          autoPlayInterval: 8000,
                          isLoop: true,
                          children: snapshot.data!
                              .map((e) => Stack(
                                    alignment: Alignment.topCenter,
                                    children: [
                                      Padding(
                                        padding: const EdgeInsets.all(10.0),
                                        child: Stack(
                                          children: [
                                            ImageUi(
                                              fileUid: e.fileUuid,
                                              maxHeight: 145,
                                            ),
                                            Positioned(
                                              right: -10,
                                              top: -10,
                                              child: Container(
                                                decoration: BoxDecoration(
                                                  color:
                                                      Get.theme.highlightColor,
                                                  borderRadius:
                                                      BorderRadius.circular(50),
                                                ),
                                                child: IconButton(
                                                  icon: const Icon(
                                                    Icons.close,
                                                    color: Colors.red,
                                                  ),
                                                  onPressed: () {
                                                    snapshot.data
                                                        ?.forEach((element) {
                                                      _advertisingDao.save(
                                                          element
                                                            ..isSeen = true);
                                                    });
                                                  },
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: Column(
                                          mainAxisSize: MainAxisSize.min,
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Container(
                                              color: Get.theme.highlightColor,
                                              child: AnimatedTextKit(
                                                repeatForever: true,
                                                animatedTexts: [
                                                  ColorizeAnimatedText(
                                                    e.title,
                                                    textStyle: const TextStyle(
                                                      fontSize: 20.0,
                                                      fontFamily: 'Horizon',
                                                    ),
                                                    colors: [
                                                      Colors.purple,
                                                      Colors.blue,
                                                      Colors.yellow,
                                                      Colors.red,
                                                    ],
                                                  ),
                                                ],
                                              ),
                                            ),
                                            const SizedBox(
                                              height: 70,
                                            ),
                                            Container(
                                              color: Get.theme.highlightColor,
                                              child: AnimatedTextKit(
                                                repeatForever: true,
                                                animatedTexts: [
                                                  TypewriterAnimatedText(
                                                      e.description),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ))
                              .toList(),
                        ));
                  }
                  return const SizedBox.shrink();
                })
          ],
        ));
  }
}
