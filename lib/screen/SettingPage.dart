import 'dart:io';
import 'package:dog_datting_client/dao/AccountDao.dart';
import 'package:dog_datting_client/repo/fileRepo.dart';
import 'package:file_picker/file_picker.dart';

import 'package:dog_datting_client/repo/AccountRepo.dart';
import 'package:dog_datting_client/screen/loginPage.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';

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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Setting"),
      ),
      body: Container(
        color: Colors.white54,
        child: Column(
          children: [
            const SizedBox(
              height: 15,
            ),
            // const ListTile(
            //   leading: Icon(Icons.arrow_back),
            //   trailing: Icon(Icons.menu),
            // ),
            Center(
              child: Stack(
                children: [
                  FutureBuilder<File?>(
                      future: _fileRepo.getAvatar(_accountRepo.currentUserId),
                      builder: (c, s) {
                        if (s.hasData && s.data != null) {
                          return CircleAvatar(
                            maxRadius: 65,
                            backgroundImage: Image.file(s.data!).image,
                          );
                        }
                        return const CircleAvatar(
                          maxRadius: 65,
                          child: Icon(CupertinoIcons.person),
                        );
                      }),
                  Positioned(
                      bottom: 10,
                      right: 0,
                      child: IconButton(
                        icon: const Icon(CupertinoIcons.camera),
                        onPressed: () async {
                          FilePickerResult? result = await FilePicker.platform
                              .pickFiles(allowMultiple: true);
                          if (result != null && result.files.isNotEmpty) {
                            if (await _accountRepo.changeAvatar(
                                result.files.map((e) => e.path!).first)) {
                              // setState(() {});
                            }
                          }
                        },
                      ))
                ],
              ),
            ),
            const SizedBox(
              height: 15,
            ),
            // Row(
            //   mainAxisAlignment: MainAxisAlignment.center,
            //   children: const [
            //     CircleAvatar(
            //       backgroundImage: AssetImage("assets/download.png"),
            //     ),
            //     SizedBox(
            //       width: 15,
            //     ),
            //     CircleAvatar(
            //       backgroundImage: AssetImage("assets/GooglePlus-logo-red.png"),
            //     ),
            //     SizedBox(
            //       width: 15,
            //     ),
            //     CircleAvatar(
            //       backgroundImage:
            //           AssetImage("assets/1_Twitter-new-icon-mobile-app.jpg"),
            //     ),
            //     SizedBox(
            //       width: 15,
            //     ),
            //     CircleAvatar(
            //       backgroundImage:
            //           AssetImage("assets/600px-LinkedIn_logo_initials.png"),
            //     )
            //   ],
            // ),
            const SizedBox(
              height: 20,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                Text(
                  "Alic  bob",
                  style: TextStyle(fontWeight: FontWeight.w900, fontSize: 26),
                )
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [Text("@peakyBlinders")],
            ),
            const SizedBox(
              height: 15,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                Text(
                  "Master manipulator, deal-maker and\n                   entrepreneur",
                  style: TextStyle(fontSize: 20),
                )
              ],
            ),
            const SizedBox(
              height: 15,
            ),
            Container(
              child: Expanded(
                  child: ListView(
                children: [
                  Card(
                    margin:
                        const EdgeInsets.only(left: 35, right: 35, bottom: 10),
                    color: Colors.white70,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30)),
                    child: const ListTile(
                      leading: Icon(
                        Icons.privacy_tip_sharp,
                        color: Colors.black54,
                      ),
                      title: Text(
                        'Privacy',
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
                  // Card(
                  //   color: Colors.white70,
                  //   margin:
                  //       const EdgeInsets.only(left: 35, right: 35, bottom: 10),
                  //   shape: RoundedRectangleBorder(
                  //       borderRadius: BorderRadius.circular(30)),
                  //   child: const ListTile(
                  //     leading: Icon(
                  //       Icons.history,
                  //       color: Colors.black54,
                  //     ),
                  //     title: Text(
                  //       'Purchase History',
                  //       style: TextStyle(
                  //           fontSize: 18, fontWeight: FontWeight.bold),
                  //     ),
                  //     trailing: Icon(
                  //       Icons.arrow_forward_ios_outlined,
                  //       color: Colors.black54,
                  //     ),
                  //   ),
                  // ),
                  const SizedBox(
                    height: 10,
                  ),
                  Card(
                    color: Colors.white70,
                    margin:
                        const EdgeInsets.only(left: 35, right: 35, bottom: 10),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30)),
                    child: const ListTile(
                      leading: Icon(Icons.help_outline, color: Colors.black54),
                      title: Text(
                        'Help & Support',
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
                    margin:
                        const EdgeInsets.only(left: 35, right: 35, bottom: 10),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30)),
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
                  const SizedBox(
                    height: 10,
                  ),
                  Card(
                    color: Colors.white70,
                    margin:
                        const EdgeInsets.only(left: 35, right: 35, bottom: 10),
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
                    margin:
                        const EdgeInsets.only(left: 35, right: 35, bottom: 10),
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
                              DropdownMenuEntry(value: "EN", label: "English"),
                              DropdownMenuEntry(value: "GR", label: "Germany")
                            ])),
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  Card(
                    color: Colors.white70,
                    margin:
                        const EdgeInsets.only(left: 35, right: 35, bottom: 10),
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
                      trailing: Icon(Icons.arrow_forward_ios_outlined),
                    ),
                  )
                ],
              )),
            )
          ],
        ),
      ),
    );
  }
}
