import 'package:dog_datting_client/dao/PostDao.dart';
import 'package:dog_datting_client/db/Post.dart';

import 'package:dog_datting_client/repo/postRepo.dart';
import 'package:dog_datting_client/screen/NewPostPage.dart';
import 'package:dog_datting_client/screen/PostUi.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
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
  final _textController = TextEditingController();
  final List<Post> _filteredPosts = <Post>[].obs;
  final List<Post> _posts = <Post>[];

  @override
  void initState() {
    _postRepo.fetchPosts();
    _postDao.watch().listen((event) {
      _posts.clear();
      _posts.addAll(event);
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
        body: Column(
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
                    label: const Text("search"),
                    border: OutlineInputBorder(
                      borderSide: const BorderSide(width: 3, color: Colors.red),
                      //<-- SEE HERE
                      borderRadius: BorderRadius.circular(50.0),
                    ),
                    prefixIcon: const Icon(Icons.search),
                    // suffixIcon: GestureDetector(
                    //   onTap: () {
                    //     // Navigator.push(context, MaterialPageRoute(builder: ));
                    //   },
                    //   child: const Row(
                    //     mainAxisAlignment: MainAxisAlignment.end,
                    //     children: [
                    //       // SizedBox(
                    //       //     height: 100,
                    //       //     child: VerticalDivider(
                    //       //       color: Colors.blueGrey,
                    //       //     )),
                    //       Icon(
                    //         CupertinoIcons.location_solid,
                    //         size: 18,
                    //       ),
                    //       // Text("2 city"),
                    //     ],
                    //   ),
                    // )
                  ),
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
        ));
  }
}
