import 'dart:io';
import 'package:dog_datting_client/db/Location.dart';
import 'package:dog_datting_client/db/Post.dart';
import 'package:dog_datting_client/db/PostType.dart';
import 'package:dog_datting_client/repo/account_repo.dart';
import 'package:dog_datting_client/repo/post_repo.dart';
import 'package:dog_datting_client/screen/AllTopicsPage.dart';
import 'package:dog_datting_client/screen/shared/attach_location_widget.dart';
import 'package:dog_datting_client/services/post_service.dart';
import 'package:dog_datting_client/utils/selecImageButtomSheet.dart';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:latlong2/latlong.dart';

class NewPostPage extends StatefulWidget {
  const NewPostPage({super.key});

  @override
  State<NewPostPage> createState() => _NewPostPageState();
}

class _NewPostPageState extends State<NewPostPage> {
  final _selectedFilePaths = <String>[].obs;
  final _startUploadPost = false.obs;
  final _topics = <String>[].obs;
  final Rx<LatLng> _location = const LatLng(0, 0).obs;

  final _accountRepo = GetIt.I.get<AccountRepo>();
  final _postService = GetIt.I.get<PostService>();
  final _postRepo = GetIt.I.get<PostRepo>();
  final TextEditingController _locationController = TextEditingController();

  final _descriptionTextController = TextEditingController();
  LatLng? _coords;

  PostType postType = PostType.SALE;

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
            padding: const EdgeInsets.only(top: 20, left: 10, right: 10),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  DropdownButtonFormField<String>(
                    decoration: InputDecoration(
                      labelText: "grouping".tr,
                      border: OutlineInputBorder(
                        borderSide:
                            const BorderSide(width: 3, color: Colors.red),
                        //<-- SEE HERE
                        borderRadius: BorderRadius.circular(5.0),
                      ),
                    ),
                    items: PostType.values
                        .map((e) => DropdownMenuItem<String>(
                              value: e.name,
                              child: Text(e.name.toLowerCase()),
                            ))
                        .toList(),
                    onChanged: (value) {
                      postType = PostType.values
                          .where((element) => element.name == value)
                          .first;
                    },
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  const SizedBox(
                    height: 10,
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
                  InputDecorator(
                    decoration: InputDecoration(labelText: "Topics".tr),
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
                                  padding: const EdgeInsets.only(left: 2),
                                  child: TextButton(
                                    onPressed: () {
                                      // _to.removeAt(index);
                                    },
                                    child: Padding(
                                      padding: const EdgeInsets.all(1.0),
                                      child: Container(
                                        decoration: BoxDecoration(
                                          color: Colors.white,
                                          border:
                                              Border.all(color: Colors.black),
                                          borderRadius:
                                              BorderRadius.circular(7),
                                        ),
                                        child: Padding(
                                          padding: const EdgeInsets.all(3.0),
                                          child: Row(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.center,
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              SizedBox(
                                                width: 110,
                                                child: Text(
                                                  _topics[index],
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  style: const TextStyle(
                                                      fontSize: 14),
                                                ),
                                              ),
                                              GestureDetector(
                                                  onTap: () {
                                                    _topics.removeAt(index);
                                                  },
                                                  child:
                                                      const Icon(Icons.close))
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
                                behavior: HitTestBehavior.translucent,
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
                                    const Icon(CupertinoIcons.add_circled)
                                  ],
                                ),
                              ),
                            )),
                    ),
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  SelectLocation(
                    locationInfoController: _locationController,
                    showDetails: false,
                    latLng: _location,
                    onSelected: (_) => _coords = _,
                  ),
                  Padding(
                    padding: const EdgeInsets.only(bottom: 40),
                    child: SizedBox(
                      height: 120,
                      child: Row(
                        children: [
                          Container(
                            width: 80,
                            height: 80,
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(50),
                                color: Colors.black12),
                            child: IconButton(
                                onPressed: () {
                                  showSelectImageBottomSheet(
                                    (_) {
                                      _selectedFilePaths.addAll(_);
                                    },
                                    multi: true,
                                  );
                                },
                                icon: const Center(
                                  child: Icon(
                                    Icons.add_a_photo_outlined,
                                    size: 25,
                                  ),
                                )),
                          ),
                          const SizedBox(
                            width: 20,
                          ),
                          Obx(
                            () => _selectedFilePaths.isNotEmpty
                                ? Expanded(
                                    child: ListView.builder(
                                        itemCount: _selectedFilePaths.length,
                                        scrollDirection: Axis.horizontal,
                                        itemBuilder: (c, index) {
                                          return Stack(
                                            children: [
                                              Padding(
                                                padding:
                                                    const EdgeInsets.all(5),
                                                child: GestureDetector(
                                                  child: ClipRRect(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            4.0),
                                                    child: Image(
                                                      image: Image.file(File(
                                                              _selectedFilePaths[
                                                                  index]))
                                                          .image,
                                                      fit: BoxFit.cover,
                                                    ),
                                                  ),
                                                  onTap: () {
                                                    Get.to(() => Scaffold(
                                                          appBar: AppBar(),
                                                          body: Padding(
                                                            padding:
                                                                const EdgeInsets
                                                                    .all(8.0),
                                                            child: Image(
                                                              image: Image.file(File(
                                                                      _selectedFilePaths[
                                                                          index]))
                                                                  .image,
                                                              fit: BoxFit.fill,
                                                            ),
                                                          ),
                                                        ));
                                                  },
                                                ),
                                              ),
                                              Align(
                                                alignment: Alignment.topLeft,
                                                child: Container(
                                                  width: 30,
                                                  height: 30,
                                                  decoration: BoxDecoration(
                                                      color: Colors.white60,
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              50)),
                                                  child: IconButton(
                                                    icon: const Icon(
                                                      CupertinoIcons.clear,
                                                      size: 16,
                                                      color: Colors.redAccent,
                                                    ),
                                                    onPressed: () {
                                                      _selectedFilePaths
                                                          .removeAt(index);
                                                    },
                                                  ),
                                                ),
                                              ),
                                            ],
                                          );
                                        }),
                                  )
                                : SizedBox(
                                    height:
                                        MediaQuery.of(context).size.height / 2,
                                    child: Center(
                                        child: Text(
                                            "not_have_image_to_your_post".tr)),
                                  ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 30,
                  )
                ],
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
                    Post post = Post(
                      topics: _topics,
                      time: DateTime.now().millisecondsSinceEpoch,
                      ownerId: _accountRepo.currentUserId,
                      description: _descriptionTextController.text,
                      fileUuids: _selectedFilePaths,
                      locationInfo: _location.value.longitude > 0 &&
                              _location.value.latitude > 0
                          ? Location(
                              lat: _location.value.latitude,
                              lon: _location.value.longitude)
                          : null,
                      location: Location(
                          lat: _coords!.latitude, lon: _coords!.longitude),
                      type: postType,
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
