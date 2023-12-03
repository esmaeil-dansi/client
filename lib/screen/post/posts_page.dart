import 'package:dog_datting_client/dao/PostDao.dart';
import 'package:dog_datting_client/db/Post.dart';
import 'package:dog_datting_client/repo/user_repo.dart';

import 'package:dog_datting_client/repo/post_repo.dart';
import 'package:dog_datting_client/screen/new_post_page.dart';
import 'package:dog_datting_client/screen/post/post_ui.dart';
import 'package:dog_datting_client/services/advertising_service.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:get/get.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

class PostsPage extends StatefulWidget {
  const PostsPage({super.key});

  @override
  State<PostsPage> createState() => _PostsPageState();
}

class _PostsPageState extends State<PostsPage> {
  final _postRepo = GetIt.I.get<PostRepo>();
  final _postDao = GetIt.I.get<PostDao>();
  final _userRepo = GetIt.I.get<UserRepo>();
  final _advertisingService = GetIt.I.get<AdvertisingService>();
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
  void dispose() {
    _advertisingService.dispose();
    super.dispose();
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
            Obx(() => _advertisingService.bannerLoaded.value
                ? Align(
                    alignment: Alignment.topCenter,
                    child: Stack(
                      children: [
                        SizedBox(
                            width: MediaQuery.of(context).size.width,
                            height: 130,
                            child: Container(
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(5.0)),
                                child: AdWidget(
                                    ad: _advertisingService.bannerAd!))),
                        Positioned(
                            right: 10,
                            top: 0,
                            child: IconButton(
                              onPressed: () => _advertisingService.close(),
                              icon: const Icon(
                                CupertinoIcons.clear_circled_solid,
                              ),
                            )),
                      ],
                    ))
                : const SizedBox.shrink()),
          ],
        ));
  }
}
