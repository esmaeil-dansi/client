import 'package:dog_datting_client/dao/PostDao.dart';
import 'package:dog_datting_client/db/Post.dart';
import 'package:dog_datting_client/db/PostType.dart';
import 'package:dog_datting_client/screen/new_post_page.dart';
import 'package:dog_datting_client/screen/post/post_ui.dart';
import 'package:dog_datting_client/services/advertising_service.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:get_it/get_it.dart';
import 'package:get/get.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

import '../../db/Location.dart';

class PostsPage extends StatefulWidget {
  const PostsPage({super.key});

  @override
  State<PostsPage> createState() => _PostsPageState();
}

class _PostsPageState extends State<PostsPage> {
  final _postDao = GetIt.I.get<PostDao>();
  final _advertisingService = GetIt.I.get<AdvertisingService>();
  final _textController = TextEditingController();
  final List<Post> _filteredPosts = <Post>[].obs;
  final List<Post> _posts = <Post>[];
  final _fabIsVisible = true.obs;
  ScrollController controller = ScrollController();

  @override
  void initState() {
    _postDao.watch().listen((event) {
      _posts.clear();
      _posts.addAll(event
        ..add(Post(
            ownerId: "1",
            description: "1",
            fileUuids: [],
            type: PostType.BUY,
            time: DateTime.now().microsecondsSinceEpoch,
            topics: [""],
            location: Location(lat: 0, lon: 0))));
      _filteredPosts.clear();
      _filteredPosts.addAll(_posts);
    });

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

    controller.addListener(() => _fabIsVisible.value =
        controller.position.userScrollDirection == ScrollDirection.forward);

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
        floatingActionButton: Obx(() => AnimatedOpacity(
              duration: const Duration(milliseconds: 100),
              opacity: _fabIsVisible.value ? 1 : 0,
              child: Padding(
                padding: const EdgeInsets.only(bottom: 50),
                child: FloatingActionButton(
                    backgroundColor: Colors.green,
                    child: const Icon(Icons.add),
                    onPressed: () {
                      Get.to(() => const NewPostPage(),
                          transition: Transition.size);
                    }),
              ),
            )),
        body: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              child: Column(
                children: [
                  TextFormField(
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
                      )),
                  Obx(() => Expanded(
                        child: ListView.separated(
                          controller: controller,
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
            ),
            Obx(() => _advertisingService.nativeBannerAdLoaded.isTrue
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
                                    ad: _advertisingService.nativeAd!))),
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
