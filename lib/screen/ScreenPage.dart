import 'package:dog_datting_client/db/Chat.dart';
import 'package:dog_datting_client/main.dart';
import 'package:dog_datting_client/repo/AccountRepo.dart';
import 'package:dog_datting_client/repo/UserRepo.dart';
import 'package:dog_datting_client/repo/messageRepo.dart';
import 'package:dog_datting_client/screen/ChatPage.dart';
import 'package:dog_datting_client/screen/ChatsPage.dart';
import 'package:dog_datting_client/screen/CircleAvatar.dart';
import 'package:dog_datting_client/screen/CircleAvatar.dart';
import 'package:dog_datting_client/screen/DoctorPage.dart';
import 'package:dog_datting_client/screen/PlacePage.dart';
import 'package:dog_datting_client/screen/PostsPage.dart';
import 'package:dog_datting_client/screen/MyPostPage.dart';
import 'package:dog_datting_client/screen/NotificationPage.dart';
import 'package:dog_datting_client/screen/profile/ProfilePage.dart';
import 'package:dog_datting_client/screen/SettingPage.dart';
import 'package:dog_datting_client/screen/ShopPage.dart';
import 'package:animate_gradient/animate_gradient.dart';
import 'package:dog_datting_client/screen/loginPage.dart';
import 'package:dog_datting_client/services/firebaseService.dart';
import 'package:dog_datting_client/utils/locationUtils.dart';
import 'package:get/get.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:rxdart/rxdart.dart';
import 'package:lottie/lottie.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../repo/postRepo.dart';

class ScreenPage extends StatefulWidget {
  const ScreenPage({super.key});

  @override
  State<ScreenPage> createState() => _HomePageState();
}

class _HomePageState extends State<ScreenPage> {
  final BehaviorSubject<int> _currentIndex = BehaviorSubject.seeded(3);
  final List<Widget> _pages = <Widget>[];
  final _accountRepo = GetIt.I.get<AccountRepo>();
  final _userRepo = GetIt.I.get<UserRepo>();

  final _locationUtils = GetIt.I.get<LocationUtils>();
  final MessageRepo _messageRepo = GetIt.I.get<MessageRepo>();
  final _locationEnabled = false.obs;
  final _postRepo = GetIt.I.get<PostRepo>();

  var isDarkMode = Get.isDarkMode.obs;

  Future<void> _checkLocation() async {
    var res = await _locationUtils.shareLocation();
    _locationEnabled.update((val) {
      _locationEnabled.value = res;
    });
  }

  @override
  void initState() {
    _messageRepo.startConnection();
    _checkLocation();
    _pages.add(const PostsPage());
    _pages.add(const PlacesPage());
    _pages.add(const DoctorPage());
    _pages.add(ProfilePage(userId: _accountRepo.currentUserId ?? "", name: ""));
    _userRepo.fetchNotifications();
    _postRepo.fetchPosts();

    GetIt.I.get<FirebaseService>().init();
    super.initState();
  }

  bool _activeNotification = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: SizedBox(
        width: MediaQuery.of(context).size.width * 8 / 10,
        child: Drawer(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                DrawerHeader(
                  padding: EdgeInsets.zero,
                  // decoration: BoxDecoration(
                  //   color: Colors.deepPurple,
                  // ),
                  child: SizedBox(
                    width: MediaQuery.of(context).size.width,
                    child: Column(
                      children: [
                        SizedBox(
                          height: 10,
                        ),
                        Avatar(
                          _accountRepo.currentUserId,
                          r: 40,
                        ),
                        SizedBox(
                          height: 10,
                        ),
                        FutureBuilder<String?>(
                            future: _accountRepo.getUsername(),
                            builder: (c, f) => Text(f.data ?? ""))
                      ],
                    ),
                  ),
                ),
                Center(
                  child: Lottie.asset('assets/wellcom.json',
                      width: 70, height: 70, repeat: true),
                ),
                Padding(
                  padding: const EdgeInsets.only(bottom: 0),
                  child: Column(
                    // crossAxisAlignment: CrossAxisAlignment.end,
                    mainAxisAlignment: MainAxisAlignment.end,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Card(
                        color: Get.theme.primaryColor,
                        margin: const EdgeInsets.only(
                            left: 1, right: 1, bottom: 10),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30)),
                        child: GestureDetector(
                          onTap: () {
                            setState(() {
                              _activeNotification = !_activeNotification;
                            });
                          },
                          child: ListTile(
                            leading: const Icon(
                              Icons.notifications_active,
                              // color: Colors.white,
                            ),
                            title: const Text(
                              'Notification',
                              style: TextStyle(
                                fontSize: 15,
                              ),
                            ),
                            trailing: CupertinoSwitch(
                              activeColor: Get.theme.indicatorColor,
                              trackColor: Get.theme.highlightColor,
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
                        color: Get.theme.primaryColor,
                        margin: const EdgeInsets.only(
                            left: 1, right: 1, bottom: 10),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30)),
                        child: ListTile(
                          leading: const Icon(
                            Icons.dark_mode,
                            // color: Colors.black,
                          ),
                          title: const Text(
                            'Dark mode',
                            style: TextStyle(
                              fontSize: 15,
                            ),
                          ),
                          trailing: Obx(() => CupertinoSwitch(
                                activeColor: Get.theme.indicatorColor,
                                trackColor: Get.theme.highlightColor,
                                value: isDarkMode.value,
                                onChanged: (value) async {
                                  SharedPreferences s =
                                      await SharedPreferences.getInstance();
                                  if (value) {
                                    Get.changeThemeMode(ThemeMode.dark);
                                    s.setBool("darkTheme", true);
                                  } else {
                                    Get.changeThemeMode(ThemeMode.light);
                                    s.setBool("darkTheme", false);
                                  }
                                  isDarkMode.update((val) {
                                    isDarkMode.value = !isDarkMode.value;
                                  });
                                  setState(() {});
                                },
                              )),
                        ),
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      // Card(
                      //   color: Colors.white70,
                      //   margin:
                      //       const EdgeInsets.only(left: 1, right: 1, bottom: 10),
                      //   shape: RoundedRectangleBorder(
                      //       borderRadius: BorderRadius.circular(30)),
                      //   child: const ListTile(
                      //     leading: Icon(
                      //       Icons.add_reaction_sharp,
                      //       color: Colors.black54,
                      //     ),
                      //     title: Text(
                      //       'Invite a Friend',
                      //       style:
                      //           TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                      //     ),
                      //     trailing: Icon(
                      //       Icons.arrow_forward_ios_outlined,
                      //       color: Colors.black54,
                      //     ),
                      //   ),
                      // ),
                      // const SizedBox(
                      //   height: 10,
                      // ),
                      Card(
                        color: Get.theme.primaryColor,
                        margin: const EdgeInsets.only(
                            left: 1, right: 1, bottom: 10),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30)),
                        child: ListTile(
                            leading: const Icon(
                              Icons.language,
                              // color: Colors.white,
                            ),
                            title: const Text(
                              'Language',
                              style: TextStyle(fontSize: 15),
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
                        color: Get.theme.primaryColor,
                        // color: Get.theme.colorScheme.onSecondaryContainer,
                        margin: const EdgeInsets.only(
                            left: 1, right: 1, bottom: 10),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30)),
                        child: ListTile(
                          leading: Icon(
                            Icons.logout,
                            // color: Colors.black,
                          ),
                          onTap: () async {
                            await _accountRepo.delete();
                            Get.offAll(() => LoginPage());
                          },
                          title: Text(
                            'Logout',
                            style: TextStyle(
                              fontSize: 15,
                            ),
                          ),
                          // trailing: Icon(Icons.arrow_forward_ios_outlined),
                        ),
                      ),
                      SizedBox(
                        height: 5,
                      ),
                      Card(
                        color: Get.theme.primaryColor,
                        margin: const EdgeInsets.only(
                            left: 1, right: 1, bottom: 10),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30)),
                        child: ListTile(
                          leading: Icon(Icons.info),
                          onTap: () async {
                            // await _accountDao.delete();
                            // Navigator.of(context).push(MaterialPageRoute(
                            //     builder: (c) => const LoginPage()));
                          },
                          title: const Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Version',
                                style: TextStyle(
                                  fontSize: 16,
                                ),
                              ),
                              Text("1.5")
                            ],
                          ),
                          // trailing: Icon(Icons.arrow_forward_ios_outlined),
                        ),
                      ),
                      SizedBox(
                        height: 10,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      appBar: AppBar(
        flexibleSpace: Container(
            // decoration: BoxDecoration(
            //   gradient: LinearGradient(
            //     begin: const FractionalOffset(0.0, 0.0),
            //     end: const FractionalOffset(1.0, 1.0),
            //     colors: <Color>[
            //       Colors.deepPurple.shade400,
            //       Colors.blue,
            //     ],
            //     stops: const <double>[0.0, 1.0],
            //     tileMode: TileMode.decal,
            //   ),
            // ),
            ),
        leading: Builder(
          builder: (c) => GestureDetector(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Avatar(GetIt.I.get<AccountRepo>().currentUserId),
            ),
            onTap: () {
              Scaffold.of(c).openDrawer();
            },
          ),
        ),
        actions: [
          Obx(() => IconButton(
              onPressed: () {},
              icon: Icon(
                CupertinoIcons.location_solid,
                color:
                    _locationEnabled.value ? Colors.limeAccent : Colors.white30,
              ))),
          IconButton(
              onPressed: () {
                Get.to(() => const ChatsPage(), transition: Transition.zoom);
              },
              icon: const Icon(
                CupertinoIcons.chat_bubble_2_fill,
                color: Colors.amberAccent,
              )),
          IconButton(
              onPressed: () {
                Get.to(() => NotificationPage());
              },
              icon: Lottie.asset('assets/bell.json',
                  width: 70, height: 70, repeat: true, fit: BoxFit.contain)),
        ],
      ),
      body: StreamBuilder<int>(
        initialData: 3,
        stream: _currentIndex.stream,
        builder: (c, s) => _pages[s.data ?? 3],
      ),
      bottomNavigationBar: BottomAppBar(
        shape: const CircularNotchedRectangle(),
        notchMargin: 5.0,
        clipBehavior: Clip.antiAlias,
        child: Container(
          decoration: const BoxDecoration(
            // color: Colors.blue,
            border: Border(
              top: BorderSide(
                // color: Colors.blue,
                width: 0.5,
              ),
            ),
          ),
          child: StreamBuilder<int>(
              initialData: _currentIndex.value,
              stream: _currentIndex.stream,
              builder: (context, snapshot) {
                return BottomNavigationBar(
                    currentIndex: snapshot.data!,
                    unselectedItemColor: Colors.blueGrey,
                    backgroundColor: Colors.blue,
                    selectedItemColor: Colors.blue,
                    onTap: _currentIndex.add,
                    items: [
                      const BottomNavigationBarItem(
                          icon: Icon(CupertinoIcons.cube), label: 'Post'),
                      BottomNavigationBarItem(
                          icon: Icon(CupertinoIcons.home), label: 'Place'),
                      const BottomNavigationBarItem(
                          icon: Icon(
                              IconData(0xf0597, fontFamily: 'MaterialIcons')),
                          label: 'Doctor'),
                      BottomNavigationBarItem(
                          icon: Avatar(
                            _accountRepo.currentUserId,
                            r: 25,
                          ),
                          label: 'My Profile')
                    ]);
              }),
        ),
      ),
    );
  }
}
