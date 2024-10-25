

import 'package:dog_datting_client/db/Location.dart';
import 'package:dog_datting_client/db/Post.dart';
import 'package:dog_datting_client/db/PostType.dart';
import 'package:dog_datting_client/repo/account_repo.dart';
import 'package:dog_datting_client/screen/all_topics_page.dart';
import 'package:dog_datting_client/screen/shared/attach_file_widget.dart';
import 'package:dog_datting_client/services/location_service.dart';
import 'package:dog_datting_client/services/post_service.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';

class NewPostPage extends StatefulWidget {
  const NewPostPage({super.key});

  @override
  State<NewPostPage> createState() => _NewPostPageState();
}

class _NewPostPageState extends State<NewPostPage> {
  final _selectedFilePaths = <String>[];
  final _startUploadPost = false.obs;
  final _topics = <String>[].obs;
  final _accountRepo = GetIt.I.get<AccountRepo>();
  final _postService = GetIt.I.get<PostService>();
  final _locationService = GetIt.I.get<LocationService>();
  final _descriptionTextController = TextEditingController();
  final _postType = PostType.DATING.obs;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text("New_post".tr),
      ),
      body: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.all(13.0),
            child: Container(
              decoration: BoxDecoration(
                  border: Border.all(color: Get.theme.primaryColor),
                  borderRadius: BorderRadius.circular(20)),
              child: Padding(
                padding: const EdgeInsets.only(top: 20, left: 10, right: 10),
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      DropdownButtonFormField<PostType>(
                        decoration: InputDecoration(
                          labelText: "grouping".tr,
                          border: OutlineInputBorder(
                            borderSide:
                                const BorderSide(width: 2, color: Colors.red),
                            //<-- SEE HERE
                            borderRadius: BorderRadius.circular(5.0),
                          ),
                        ),
                        items: PostType.values
                            .map((e) => DropdownMenuItem<PostType>(
                                  value: e,
                                  child: Text(e.name.toLowerCase().tr),
                                ))
                            .toList(),
                        onChanged: (value) {
                          _postType.value = value!;
                        },
                      ),
                      const SizedBox(
                        height: 20,
                      ),
                      TextField(
                        maxLines: 3,
                        minLines: 2,
                        controller: _descriptionTextController,
                        maxLength: 800,
                        decoration: InputDecoration(
                          labelText: "${"Whats_in_your_mind".tr}?",
                          border: OutlineInputBorder(
                            borderSide:
                                const BorderSide(width: 3, color: Colors.red),
                            //<-- SEE HERE
                            borderRadius: BorderRadius.circular(5.0),
                          ),
                        ),
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      Obx(
                        () => _postType.value == PostType.LOST
                            ? const SizedBox.shrink()
                            : InputDecorator(
                                decoration:
                                    InputDecoration(labelText: "Topics".tr),
                                child: Container(
                                  height: 120,
                                  color: Get.theme.highlightColor,
                                  child: Obx(() => _topics.isNotEmpty
                                      ? GridView.builder(
                                          gridDelegate:
                                              const SliverGridDelegateWithFixedCrossAxisCount(
                                            crossAxisCount: 2,
                                            childAspectRatio: 4,
                                          ),
                                          itemCount: _topics.length,
                                          itemBuilder: (c, index) {
                                            return Padding(
                                              padding: const EdgeInsets.only(
                                                  left: 2),
                                              child: TextButton(
                                                onPressed: () {
                                                  // _to.removeAt(index);
                                                },
                                                child: Padding(
                                                  padding:
                                                      const EdgeInsets.all(1.0),
                                                  child: Container(
                                                    decoration: BoxDecoration(
                                                      color: Colors.white,
                                                      border: Border.all(
                                                          color: Colors.black),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              7),
                                                    ),
                                                    child: Padding(
                                                      padding:
                                                          const EdgeInsets.all(
                                                              3.0),
                                                      child: Row(
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .center,
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .spaceBetween,
                                                        children: [
                                                          SizedBox(
                                                            width: 110,
                                                            child: Text(
                                                              _topics[index],
                                                              overflow:
                                                                  TextOverflow
                                                                      .ellipsis,
                                                              style:
                                                                  const TextStyle(
                                                                      fontSize:
                                                                          14),
                                                            ),
                                                          ),
                                                          GestureDetector(
                                                              onTap: () {
                                                                _topics
                                                                    .removeAt(
                                                                        index);
                                                              },
                                                              child: const Icon(
                                                                  Icons.close))
                                                        ],
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            );
                                          },
                                        )
                                      : Center(
                                          child: GestureDetector(
                                            behavior:
                                                HitTestBehavior.translucent,
                                            onTap: () {
                                              Get.to(() => AllTopicsPage(
                                                    onSubmit: (topics) {
                                                      _topics.clear();
                                                      _topics.addAll(topics);
                                                    },
                                                  ));
                                            },
                                            child: Column(
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                Text("Add_topics_to_post".tr),
                                                const SizedBox(
                                                  height: 10,
                                                ),
                                                const Icon(
                                                    CupertinoIcons.add_circled)
                                              ],
                                            ),
                                          ),
                                        )),
                                ),
                              ),
                      ),
                      const SizedBox(
                        height: 20,
                      ),
                      AttachFileWidget(
                        onAttach: (_) {
                          _selectedFilePaths.clear();
                          _selectedFilePaths.addAll(_);
                        },
                        multi: true,
                      ),
                      const SizedBox(
                        height: 30,
                      )
                    ],
                  ),
                ),
              ),
            ),
          ),
          Padding(
            padding:
                const EdgeInsets.only(top: 20, left: 4, right: 4, bottom: 3),
            child: Align(
              alignment: Alignment.bottomCenter,
              child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                      minimumSize: Size(MediaQuery.of(context).size.width, 55),
                      backgroundColor: Colors.green),
                  onPressed: () async {
                    _startUploadPost.value = true;
                    var location = await _locationService.getPosition();
                    Post post = Post(
                      topics: _topics,
                      time: DateTime.now().millisecondsSinceEpoch,
                      ownerId: _accountRepo.currentUserId,
                      description: _descriptionTextController.text,
                      fileUuids: _selectedFilePaths,
                      location: Location(
                          lat: location.latitude, lon: location.longitude),
                      type: _postType.value,
                    );
                    var res = await _postService.uploadPostToServer(post);
                    _startUploadPost.value = false;
                    if (res != null) {
                      _postService.fetchPosts(0);
                      Fluttertoast.showToast(
                          msg: "your post is  successful",
                          toastLength: Toast.LENGTH_SHORT,
                          gravity: ToastGravity.CENTER,
                          timeInSecForIosWeb: 1,
                          backgroundColor: Colors.blueAccent,
                          textColor: Colors.white,
                          fontSize: 16.0);
                      Get.back();
                    } else {
                      Fluttertoast.showToast(
                          msg: "error ! please try later",
                          toastLength: Toast.LENGTH_SHORT,
                          gravity: ToastGravity.CENTER,
                          timeInSecForIosWeb: 1,
                          backgroundColor: Colors.blueAccent,
                          textColor: Colors.red,
                          fontSize: 16.0);
                    }
                  },
                  child: Obx(() => _startUploadPost.value
                      ? const SizedBox(
                          height: 30,
                          child: Center(
                            child: CircularProgressIndicator(),
                          ),
                        )
                      : Text(
                          "Submit_Post".tr,
                          style: const TextStyle(fontSize: 18),
                        ))),
            ),
          )
        ],
      ),
    );
  }
}
