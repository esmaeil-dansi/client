import 'dart:io';

import 'package:dog_datting_client/dao/PostDao.dart';
import 'package:dog_datting_client/db/Post.dart';
import 'package:dog_datting_client/db/PostType.dart';
import 'package:dog_datting_client/models/GermanCity.dart';
import 'package:dog_datting_client/repo/AccountRepo.dart';
import 'package:dog_datting_client/repo/I18N.dart';
import 'package:dog_datting_client/repo/postRepo.dart';
import 'package:dog_datting_client/screen/stateSelectionPage.dart';
import 'package:dog_datting_client/services/postService.dart';
import 'package:dog_datting_client/utils/locationUtils.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:rxdart/rxdart.dart';
import 'package:image_picker/image_picker.dart';
import 'package:file_picker/file_picker.dart';
import 'package:fluttertoast/fluttertoast.dart';

class NewPostPage extends StatefulWidget {
  const NewPostPage({super.key});

  @override
  State<NewPostPage> createState() => _NewPostPageState();
}

class _NewPostPageState extends State<NewPostPage> {
  final BehaviorSubject<List<String>> _selectedFilePaths =
      BehaviorSubject.seeded([]);
  final BehaviorSubject<bool> _startUploadPost = BehaviorSubject.seeded(false);
  final _i18n = GetIt.I.get<I18N>();

  final _postRepo = GetIt.I.get<PostRepo>();
  final _accountRepo = GetIt.I.get<AccountRepo>();
  final _postService = GetIt.I.get<PostService>();
  final _postDao = GetIt.I.get<PostDao>();
  final TextEditingController _locationController = TextEditingController();

  final _descriptionTextController = TextEditingController();
  final _titleTextController = TextEditingController();

  PostType postType = PostType.SALE;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(_i18n.get("New post")),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Stack(
          // mainAxisSize: MainAxisSize.min,
          // mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Column(
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top: 5),
                      child: Icon(Icons.group),
                    ),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(left: 8, right: 8),
                        child: DropdownButtonFormField<String>(
                          decoration: InputDecoration(
                            labelText: "grouping",
                            border: OutlineInputBorder(
                              borderSide:
                                  const BorderSide(width: 3, color: Colors.red),
                              //<-- SEE HERE
                              borderRadius: BorderRadius.circular(20.0),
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
                      ),
                    )
                  ],
                ),
                SizedBox(
                  height: 20,
                ),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top: 5),
                      child: Icon(Icons.title),
                    ),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(left: 8, right: 8),
                        child: TextField(
                          controller: _titleTextController,
                          maxLines: 2,
                          minLines: 1,
                          decoration: InputDecoration(
                            labelText: "title",
                            border: OutlineInputBorder(
                              borderSide:
                                  const BorderSide(width: 3, color: Colors.red),
                              //<-- SEE HERE
                              borderRadius: BorderRadius.circular(20.0),
                            ),
                          ),
                        ),
                      ),
                    )
                  ],
                ),
                SizedBox(
                  height: 30,
                ),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top: 5),
                      child: Icon(Icons.location_on),
                    ),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(left: 8, right: 8),
                        child: TextFormField(
                          controller: _locationController,
                          readOnly: true,
                          focusNode: FocusNode(canRequestFocus: false),
                          decoration: InputDecoration(
                            hintText: "location",
                            suffixIcon: Icon(Icons.arrow_drop_down),
                            border: OutlineInputBorder(
                              borderSide:
                                  const BorderSide(width: 3, color: Colors.red),
                              //<-- SEE HERE
                              borderRadius: BorderRadius.circular(20.0),
                            ),
                          ),
                          onTap: () {
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (c) => StateSelectionPage(
                                          onSelected: (_) {
                                            _locationController.text =
                                                "${_.state}-${_.name}";
                                          },
                                        )));
                          },
                        ),
                      ),
                    )
                  ],
                ),
                SizedBox(
                  height: 30,
                ),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top: 5),
                      child: Icon(CupertinoIcons.captions_bubble),
                    ),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(left: 8, right: 8),
                        child: TextField(
                          maxLines: 6,
                          minLines: 4,
                          controller: _descriptionTextController,
                          maxLength: 800,
                          decoration: InputDecoration(
                            labelText: "Whats in your mind?",
                            border: OutlineInputBorder(
                              borderSide:
                                  const BorderSide(width: 3, color: Colors.red),
                              //<-- SEE HERE
                              borderRadius: BorderRadius.circular(20.0),
                            ),
                          ),
                        ),
                      ),
                    )
                  ],
                ),
                SizedBox(
                  height: 30,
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
                                final RelativeRect position =
                                    buttonMenuPosition(context);
                                showMenu(
                                    context: context,
                                    position: position,
                                    items: [
                                      PopupMenuItem<int>(
                                        value: 0,
                                        child:
                                            Text(_i18n.get("select-gallery")),
                                      ),
                                      PopupMenuItem<int>(
                                        value: 1,
                                        child: Text(_i18n.get("open_camera")),
                                      ),
                                    ]).then(
                                    (value) => _handelAttachImage(value ?? 2));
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
                                      s.data!.length > 0
                                  ? Expanded(
                                      child: ListView.builder(
                                          itemCount: s.data?.length,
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
                                                                s.data![index]))
                                                            .image,
                                                        fit: BoxFit.cover,
                                                      ),
                                                    ),
                                                    onTap: () {
                                                      Navigator.push(context,
                                                          MaterialPageRoute(
                                                              builder: (c) {
                                                        return Scaffold(
                                                          appBar: AppBar(),
                                                          body: Padding(
                                                            padding:
                                                                const EdgeInsets
                                                                    .all(8.0),
                                                            child: Image(
                                                              image: Image.file(
                                                                      File(s.data![
                                                                          index]))
                                                                  .image,
                                                              fit: BoxFit.fill,
                                                            ),
                                                          ),
                                                        );
                                                      }));
                                                    },
                                                  ),
                                                ),
                                                Align(
                                                  alignment: Alignment.topLeft,
                                                  child: Container(
                                                    width: 20,
                                                    height: 20,
                                                    decoration: BoxDecoration(
                                                        color: Colors.white60,
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(50)),
                                                    child: IconButton(
                                                      icon: const Icon(
                                                        CupertinoIcons.clear,
                                                        size: 16,
                                                        color: Colors.redAccent,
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
                                      height:
                                          MediaQuery.of(context).size.height /
                                              2,
                                      child: const Center(
                                          child: Text(
                                              "not have image to your post")),
                                    ),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                  Divider(),
                  Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: SizedBox(
                      width: double.infinity,
                      height: 40,
                      child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.green),
                          onPressed: () async {
                            _startUploadPost.add(true);
                            Post post = Post(
                              title: _titleTextController.text,
                              time: DateTime.now().millisecondsSinceEpoch,
                              ownerId: _accountRepo.currentUserId,
                              description: _descriptionTextController.text,
                              fileUuids: _selectedFilePaths.value,
                              type: postType,
                            );
                            var res =
                                await _postService.uploadPostToServer(post);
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
                                  return const Center(
                                    child: CircularProgressIndicator(),
                                  );
                                }
                                return Text(
                                  _i18n.get("Submit Post"),
                                  style: TextStyle(fontSize: 18),
                                );
                              })),
                    ),
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  void _handelAttachImage(int key) async {
    if (key == 0) {
      FilePickerResult? result =
          await FilePicker.platform.pickFiles(allowMultiple: true);

      if (result != null && result.files.isNotEmpty) {
        _selectedFilePaths.add(result.files.map((e) => e.path!).toList());
      }
      ;
    } else if (key == 1) {
      var res = await ImagePicker().pickImage(source: ImageSource.camera);
      if (res != null) {
        List<String> f = _selectedFilePaths.value;
        f.add(res.path);
        _selectedFilePaths.add(f);
      }
    }
  }

  RelativeRect buttonMenuPosition(BuildContext context) {
    final RenderBox bar = context.findRenderObject() as RenderBox;
    final RenderBox overlay =
        Overlay.of(context).context.findRenderObject() as RenderBox;
    const Offset offset = Offset.zero;
    final RelativeRect position = RelativeRect.fromRect(
      Rect.fromPoints(
        bar.localToGlobal(bar.size.bottomLeft(offset), ancestor: overlay),
        bar.localToGlobal(bar.size.bottomLeft(offset), ancestor: overlay),
      ),
      offset & overlay.size,
    );
    return position;
  }
}
