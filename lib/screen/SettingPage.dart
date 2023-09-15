import 'dart:io';
import 'package:dog_datting_client/dao/AccountDao.dart';
import 'package:dog_datting_client/repo/fileRepo.dart';
import 'package:dog_datting_client/screen/MyPostPage.dart';
import 'package:dog_datting_client/screen/NewStoryPage.dart';
import 'package:dog_datting_client/screen/profile/ProfilePage.dart';
import 'package:dog_datting_client/services/userService.dart';
import 'package:file_picker/file_picker.dart';
import 'package:get/get.dart';

import 'package:dog_datting_client/repo/AccountRepo.dart';
import 'package:dog_datting_client/screen/loginPage.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:rxdart/rxdart.dart';

class SettingPage extends StatefulWidget {
  const SettingPage({super.key});

  @override
  State<SettingPage> createState() => _SettingPageState();
}

class _SettingPageState extends State<SettingPage> {
  var _activeNotification = true;

  final _accountRepo = GetIt.I.get<AccountRepo>();
  final _accountDao = GetIt.I.get<AccountDao>();
  final _fileRepo = GetIt.I.get<FileRepo>();
  final _userService = GetIt.I.get<UserService>();

  BehaviorSubject<bool> uploading = BehaviorSubject.seeded(false);
  BehaviorSubject<String> newAvatarPath = BehaviorSubject.seeded("");
  String path = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: Colors.white54,
        child: Padding(
          padding: const EdgeInsets.only(top: 30, bottom: 10),
          child: Align(
            alignment: Alignment.topCenter,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  children: [
                    Stack(
                      children: [
                        StreamBuilder<bool>(
                            stream: uploading.stream,
                            builder: (context, snapshot) {
                              return path.isNotEmpty
                                  ? CircleAvatar(
                                      maxRadius: 65,
                                      child: CircularProgressIndicator(),
                                      backgroundImage:
                                          Image.file(File(path)).image,
                                    )
                                  : FutureBuilder<File?>(
                                      future: _fileRepo.getAvatar(
                                          _accountRepo.currentUserId),
                                      builder: (c, s) {
                                        if (s.hasData && s.data != null) {
                                          return CircleAvatar(
                                            maxRadius: 65,
                                            backgroundImage:
                                                Image.file(s.data!).image,
                                          );
                                        }
                                        return const CircleAvatar(
                                          maxRadius: 65,
                                          child: Icon(CupertinoIcons.person),
                                        );
                                      });
                            }),
                        Positioned(
                            bottom: 10,
                            right: 0,
                            child: Container(
                              decoration: BoxDecoration(
                                  color: Colors.blueGrey,
                                  borderRadius: BorderRadius.circular(50)),
                              child: IconButton(
                                icon: const Icon(
                                  CupertinoIcons.camera,
                                  color: Colors.white,
                                ),
                                onPressed: () async {
                                  FilePickerResult? result = await FilePicker
                                      .platform
                                      .pickFiles(allowMultiple: true);
                                  if (result != null &&
                                      result.files.isNotEmpty) {
                                    path = result.files.first.path!;
                                    uploading.add(true);
                                    if (await _accountRepo.changeAvatar(result
                                        .files
                                        .map((e) => e.path!)
                                        .first)) {
                                      path = "";
                                      uploading.add(false);
                                    }
                                  }
                                },
                              ),
                            )),
                      ],
                    ),
                    Padding(
                      padding: const EdgeInsets.only(top: 30, bottom: 15),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          MouseRegion(
                            cursor: MouseCursor.defer,
                            child: GestureDetector(
                              behavior: HitTestBehavior.translucent,
                              onTap: () {
                                Get.to(() => ProfilePage(
                                      userId: _accountRepo.currentUserId,
                                      name: "edansi",
                                    ));
                              },
                              child: Container(
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(5),
                                    border: Border.all(color: Colors.black)),
                                child: Padding(
                                  padding: const EdgeInsets.only(
                                      left: 8, right: 8, top: 4, bottom: 4),
                                  child: Row(
                                    children: [
                                      Icon(Icons.person_2_outlined),
                                      Text("open profile")
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                          SizedBox(
                            width: 20,
                          ),
                          // ElevatedButton(
                          //     style: ElevatedButton.styleFrom(
                          //         backgroundColor: Colors.blueGrey),
                          //     onPressed: () {
                          //       Navigator.push(
                          //           context,
                          //           MaterialPageRoute(
                          //               builder: (d) => NewStoryPage()));
                          //     },
                          //     child: Text("New story")),
                        ],
                      ),
                    ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.only(bottom: 20, top: 10),
                  child: Align(
                    alignment: Alignment.bottomCenter,
                    child: ListView(
                      shrinkWrap: true,
                      children: [
                        Card(
                          margin: const EdgeInsets.only(
                              left: 35, right: 35, bottom: 10, top: 30),
                          color: Colors.white70,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30)),
                          child: GestureDetector(
                            onTap: () {
                              Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (c) => MyPostPage()));
                            },
                            child: ListTile(
                              leading: Icon(
                                Icons.person,
                                color: Colors.blue,
                              ),
                              title: Text(
                                'MyPost',
                                style: TextStyle(
                                    fontSize: 18, fontWeight: FontWeight.bold),
                              ),
                              trailing: IconButton(
                                onPressed: () {
                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                          builder: (c) => MyPostPage()));
                                },
                                icon: Icon(Icons.arrow_forward_ios_outlined),
                                color: Colors.black54,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                        Card(
                          color: Colors.white70,
                          margin: const EdgeInsets.only(
                              left: 35, right: 35, bottom: 10),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30)),
                          child: GestureDetector(
                            onTap: () {
                              setState(() {
                                _activeNotification = !_activeNotification;
                              });
                            },
                            child: ListTile(
                              leading: Icon(
                                Icons.notifications_active,
                                color: Colors.blue,
                              ),
                              title: Text(
                                'Notification',
                                style: TextStyle(
                                    fontSize: 18, fontWeight: FontWeight.bold),
                              ),
                              trailing: CupertinoSwitch(
                                value: _activeNotification,
                                onChanged: (value) {
                                  setState(() {
                                    _activeNotification = value;
                                  });
                                },
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                        Card(
                          color: Colors.white70,
                          margin: const EdgeInsets.only(
                              left: 35, right: 35, bottom: 10),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30)),
                          child: const ListTile(
                            leading: Icon(
                              Icons.add_reaction_sharp,
                              color: Colors.black54,
                            ),
                            title: Text(
                              'Invite a Friend',
                              style: TextStyle(
                                  fontSize: 18, fontWeight: FontWeight.bold),
                            ),
                            trailing: Icon(
                              Icons.arrow_forward_ios_outlined,
                              color: Colors.black54,
                            ),
                          ),
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                        Card(
                          color: Colors.white70,
                          margin: const EdgeInsets.only(
                              left: 35, right: 35, bottom: 10),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30)),
                          child: ListTile(
                              leading: Icon(
                                Icons.language,
                                color: Colors.blue,
                              ),
                              title: Text(
                                'Language',
                                style: TextStyle(
                                    fontSize: 18, fontWeight: FontWeight.bold),
                              ),
                              trailing: DropdownMenu(
                                  enableSearch: false,
                                  onSelected: (t) {},
                                  dropdownMenuEntries: [
                                    DropdownMenuEntry(
                                        value: "EN", label: "English"),
                                    DropdownMenuEntry(
                                        value: "GR", label: "Germany")
                                  ])),
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                        Card(
                          color: Colors.white70,
                          margin: const EdgeInsets.only(
                              left: 35, right: 35, bottom: 10),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30)),
                          child: ListTile(
                            leading: Icon(
                              Icons.logout,
                              color: Colors.blue,
                            ),
                            onTap: () async {
                              await _accountDao.delete();
                              Navigator.of(context).push(MaterialPageRoute(
                                  builder: (c) => const LoginPage()));
                            },
                            title: Text(
                              'Logout',
                              style: TextStyle(
                                  fontSize: 18, fontWeight: FontWeight.bold),
                            ),
                            // trailing: Icon(Icons.arrow_forward_ios_outlined),
                          ),
                        )
                      ],
                    ),
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
