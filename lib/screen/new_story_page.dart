// import 'dart:io';
//
// import 'package:dog_datting_client/dao/DoctorDao.dart';
// import 'package:dog_datting_client/dao/StoryDao.dart';
// import 'package:dog_datting_client/db/Doctor.dart';
// import 'package:dog_datting_client/db/PostType.dart';
// import 'package:dog_datting_client/db/Story.dart';
// import 'package:dog_datting_client/repo/account_repo.dart';
// import 'package:get/get.dart';
// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:get_it/get_it.dart';
// import 'package:rxdart/rxdart.dart';
// import 'package:file_picker/file_picker.dart';
// import 'package:fluttertoast/fluttertoast.dart';
//
// import '../services/user_service.dart';
//
// class NewStoryPage extends StatefulWidget {
//   const NewStoryPage({super.key});
//
//   @override
//   State<NewStoryPage> createState() => _NewStoryPageState();
// }
//
// class _NewStoryPageState extends State<NewStoryPage> {
//   // final BehaviorSubject<String> _selectedFilePaths = BehaviorSubject.seeded("");
//   // final BehaviorSubject<bool> _startUploadPost = BehaviorSubject.seeded(false);
//
//   final _accountRepo = GetIt.I.get<AccountRepo>();
//   final _userService = GetIt.I.get<UserService>();
//   final _storyDao = GetIt.I.get<StoryDao>();
//
//   final _textController = TextEditingController();
//
//   PostType postType = PostType.SALE;
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         leading: IconButton(
//           icon: const Icon(Icons.close),
//           onPressed: () => Navigator.pop(context),
//         ),
//         title: Text("New story".tr),
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(8.0),
//         child: Stack(
//           // mainAxisSize: MainAxisSize.min,
//           // mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//           children: [
//             Padding(
//               padding: const EdgeInsets.only(top: 50),
//               child: Column(
//                 children: [
//                   Center(
//                     child: StreamBuilder<String?>(
//                         stream: _selectedFilePaths,
//                         builder: (context, snapshot) {
//                           if (snapshot.hasData &&
//                               snapshot.data!.isNotEmpty &&
//                               snapshot.data != null) {
//                             return CircleAvatar(
//                               maxRadius: 65,
//                               backgroundImage:
//                                   Image.file(File(snapshot.data!)).image,
//                             );
//                           } else {
//                             return CircleAvatar(
//                               maxRadius: 65,
//                               backgroundColor: Colors.blueGrey,
//                               child: Center(
//                                 child: IconButton(
//                                   onPressed: () async {
//                                     FilePickerResult? result = await FilePicker
//                                         .platform
//                                         .pickFiles(allowMultiple: false);
//                                     if (result != null &&
//                                         result.files.isNotEmpty) {
//                                       _selectedFilePaths
//                                           .add(result.files.first.path!);
//                                     }
//                                   },
//                                   icon: Icon(
//                                     Icons.add_a_photo_outlined,
//                                     size: 30,
//                                   ),
//                                 ),
//                               ),
//                             );
//                           }
//                         }),
//                   ),
//                   SizedBox(
//                     height: 60,
//                   ),
//                   Padding(
//                     padding: const EdgeInsets.all(8.0),
//                     child: TextField(
//                       minLines: 2,
//                       maxLines: 5,
//                       maxLength: 100,
//                       controller: _textController,
//                       decoration: InputDecoration(
//                         labelText: "description",
//                         border: OutlineInputBorder(
//                           borderSide:
//                               const BorderSide(width: 3, color: Colors.red),
//                           //<-- SEE HERE
//                           borderRadius: BorderRadius.circular(20.0),
//                         ),
//                         // prefixIcon: const Icon(Icons.),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//             Align(
//               alignment: Alignment.bottomCenter,
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.end,
//                 mainAxisAlignment: MainAxisAlignment.end,
//                 children: [
//                   Padding(
//                     padding: const EdgeInsets.only(bottom: 10),
//                     child: SizedBox(
//                       width: double.infinity,
//                       height: 40,
//                       child: ElevatedButton(
//                           style: ElevatedButton.styleFrom(
//                               backgroundColor: Colors.green),
//                           onPressed: () async {
//                             _startUploadPost.add(true);
//                             Story story = Story(
//                               description: _textController.text,
//                               userId: _accountRepo.currentUserId,
//                               fileInfo: _selectedFilePaths.value,
//                               time: 0,
//                             );
//                             var res = await _userService.saveStory(story);
//                             _startUploadPost.add(false);
//                             if (res) {
//                               _storyDao.save(story);
//
//                               Navigator.pop(context);
//                             } else {
//                               Fluttertoast.showToast(
//                                   msg: "error ! please try later",
//                                   toastLength: Toast.LENGTH_SHORT,
//                                   gravity: ToastGravity.CENTER,
//                                   timeInSecForIosWeb: 1,
//                                   backgroundColor: Colors.blueAccent,
//                                   textColor: Colors.red,
//                                   fontSize: 16.0);
//                             }
//                           },
//                           child: StreamBuilder<bool>(
//                               stream: _startUploadPost,
//                               builder: (context, snapshot) {
//                                 if (snapshot.hasData &&
//                                     snapshot.data != null &&
//                                     snapshot.data!) {
//                                   return const Center(
//                                     child: CircularProgressIndicator(),
//                                   );
//                                 }
//                                 return Text(
//                                   "Submit".tr,
//                                   style: const TextStyle(fontSize: 18),
//                                 );
//                               })),
//                     ),
//                   )
//                 ],
//               ),
//             )
//           ],
//         ),
//       ),
//     );
//   }
// }
