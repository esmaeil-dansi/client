import 'dart:io';

import 'package:dog_datting_client/dao/PostDao.dart';
import 'package:dog_datting_client/db/Location.dart';
import 'package:dog_datting_client/db/Post.dart';
import 'package:dog_datting_client/db/PostType.dart';
import 'package:dog_datting_client/models/GermanCity.dart';
import 'package:dog_datting_client/repo/AccountRepo.dart';
import 'package:dog_datting_client/screen/AllTopicsPage.dart';
import 'package:dog_datting_client/screen/stateSelectionPage.dart';
import 'package:dog_datting_client/services/postService.dart';
import 'package:dog_datting_client/utils/selecImageButtomSheet.dart';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:rxdart/rxdart.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';

class NewPostPage extends StatefulWidget {
  const NewPostPage({super.key});

  @override
  State<NewPostPage> createState() => _NewPostPageState();
}

class _NewPostPageState extends State<NewPostPage> {
  final BehaviorSubject<List<String>> _selectedFilePaths =
      BehaviorSubject.seeded([]);
  final BehaviorSubject<bool> _startUploadPost = BehaviorSubject.seeded(false);
  final _topics = <String>[].obs;

  final _accountRepo = GetIt.I.get<AccountRepo>();
  final _postService = GetIt.I.get<PostService>();
  final _postDao = GetIt.I.get<PostDao>();
  final TextEditingController _locationController = TextEditingController();

  final _descriptionTextController = TextEditingController();
  final _titleTextController = TextEditingController();
  Coords? coords;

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
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Column(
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
                      TextField(
                        controller: _titleTextController,
                        maxLines: 2,
                        minLines: 1,
                        decoration: InputDecoration(
                          labelText: "title".tr,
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
                      TextFormField(
                        controller: _locationController,
                        readOnly: true,
                        focusNode: FocusNode(canRequestFocus: false),
                        decoration: InputDecoration(
                          hintText: "location".tr,
                          suffixIcon: const Icon(Icons.arrow_drop_down),
                          border: OutlineInputBorder(
                            borderSide:
                                const BorderSide(width: 3, color: Colors.red),
                            //<-- SEE HERE
                            borderRadius: BorderRadius.circular(5.0),
                          ),
                        ),
                        onTap: () {
                          Get.to(() => StateSelectionPage(
                                onSelected: (_) {
                                  coords = _.coords;
                                  _locationController.text =
                                      "${_.state}-${_.name}";
                                },
                              ));
                        },
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      TextField(
                        maxLines: 6,
                        minLines: 4,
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
                                          padding: const EdgeInsets.all(4.0),
                                          child: Container(
                                            decoration: BoxDecoration(
                                              color: Colors.white,
                                              border: Border.all(
                                                  color: Colors.black),
                                              borderRadius:
                                                  BorderRadius.circular(7),
                                            ),
                                            child: Padding(
                                              padding:
                                                  const EdgeInsets.all(3.0),
                                              child: Row(
                                                // crossAxisAlignment:
                                                //     CrossAxisAlignment.start,
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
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
                    ],
                  ),
                  Align(
                    alignment: Alignment.bottomCenter,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        const Divider(),
                        SizedBox(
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
                                          _handelAttachImage(_);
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
                              StreamBuilder(
                                stream: _selectedFilePaths.stream,
                                builder: (c, s) {
                                  return Container(
                                    child: s.hasData &&
                                            s.data != null &&
                                            s.data!.isNotEmpty
                                        ? Expanded(
                                            child: ListView.builder(
                                                itemCount: s.data?.length,
                                                scrollDirection:
                                                    Axis.horizontal,
                                                itemBuilder: (c, index) {
                                                  return Stack(
                                                    children: [
                                                      Padding(
                                                        padding:
                                                            const EdgeInsets
                                                                .all(5),
                                                        child: GestureDetector(
                                                          child: ClipRRect(
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        4.0),
                                                            child: Image(
                                                              image: Image.file(
                                                                      File(s.data![
                                                                          index]))
                                                                  .image,
                                                              fit: BoxFit.cover,
                                                            ),
                                                          ),
                                                          onTap: () {
                                                            Get.to(
                                                                () => Scaffold(
                                                                      appBar:
                                                                          AppBar(),
                                                                      body:
                                                                          Padding(
                                                                        padding: const EdgeInsets
                                                                            .all(
                                                                            8.0),
                                                                        child:
                                                                            Image(
                                                                          image:
                                                                              Image.file(File(s.data![index])).image,
                                                                          fit: BoxFit
                                                                              .fill,
                                                                        ),
                                                                      ),
                                                                    ));
                                                          },
                                                        ),
                                                      ),
                                                      Align(
                                                        alignment:
                                                            Alignment.topLeft,
                                                        child: Container(
                                                          width: 20,
                                                          height: 20,
                                                          decoration: BoxDecoration(
                                                              color: Colors
                                                                  .white60,
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          50)),
                                                          child: IconButton(
                                                            icon: const Icon(
                                                              CupertinoIcons
                                                                  .clear,
                                                              size: 16,
                                                              color: Colors
                                                                  .redAccent,
                                                            ),
                                                            onPressed: () {
                                                              List<String> p =
                                                                  _selectedFilePaths
                                                                      .value;
                                                              p.removeAt(index);
                                                              _selectedFilePaths
                                                                  .add(p);
                                                            },
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  );
                                                }),
                                          )
                                        : SizedBox(
                                            height: MediaQuery.of(context)
                                                    .size
                                                    .height /
                                                2,
                                            child: Center(
                                                child: Text(
                                                    "not_have_image_to_your_post"
                                                        .tr)),
                                          ),
                                  );
                                },
                              ),
                            ],
                          ),
                        ),
                        const Divider(),
                      ],
                    ),
                  )
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(4.0),
            child: Align(
              alignment: Alignment.bottomCenter,
              child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                      minimumSize: Size(MediaQuery.of(context).size.width, 55),
                      backgroundColor: Colors.green),
                  onPressed: () async {
                    _startUploadPost.add(true);
                    Post post = Post(
                      title: _titleTextController.text,
                      topics: _topics.value,
                      time: DateTime.now().millisecondsSinceEpoch,
                      ownerId: _accountRepo.currentUserId,
                      description: _descriptionTextController.text,
                      fileUuids: _selectedFilePaths.value,
                      location: Location(lat: coords!.lat, lon: coords!.lon),
                      type: postType,
                    );
                    var res = await _postService.uploadPostToServer(post);
                    _startUploadPost.add(false);
                    if (res != null) {
                      _postDao.save(post
                        ..postId = res.$1
                        ..time = res.$2);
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
                  child: StreamBuilder<bool>(
                      stream: _startUploadPost,
                      builder: (context, snapshot) {
                        if (snapshot.hasData &&
                            snapshot.data != null &&
                            snapshot.data!) {
                          return const SizedBox(
                            height: 30,
                            child: Center(
                              child: CircularProgressIndicator(),
                            ),
                          );
                        }
                        return Text(
                          "Submit_Post".tr,
                          style: const TextStyle(fontSize: 18),
                        );
                      })),
            ),
          )
        ],
      ),
    );
  }

  void _handelAttachImage(List<String> paths) {
    List<String> f = _selectedFilePaths.value;
    f.addAll(paths);
    _selectedFilePaths.add(f);
  }
}
