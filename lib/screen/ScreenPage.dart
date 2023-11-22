import 'package:dog_datting_client/repo/AccountRepo.dart';
import 'package:dog_datting_client/repo/Constance.dart';
import 'package:dog_datting_client/repo/UserRepo.dart';
import 'package:dog_datting_client/repo/messageRepo.dart';
import 'package:dog_datting_client/screen/AdminRequestsPage.dart';
import 'package:dog_datting_client/screen/ChatsPage.dart';
import 'package:dog_datting_client/screen/CircleAvatar.dart';
import 'package:dog_datting_client/screen/DoctorPage.dart';
import 'package:dog_datting_client/screen/PlacePage.dart';
import 'package:dog_datting_client/screen/PostsPage.dart';
import 'package:dog_datting_client/screen/NotificationPage.dart';
import 'package:dog_datting_client/screen/shop/shop_page.dart';
import 'package:dog_datting_client/screen/profile/ProfilePage.dart';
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
import 'NewAdvertismentPage.dart';

class ScreenPage extends StatefulWidget {
  const ScreenPage({super.key});

  @override
  State<ScreenPage> createState() => _HomePageState();
}

class _HomePageState extends State<ScreenPage> {
  late SharedPreferences _sharedPreferences;

  final BehaviorSubject<int> _currentIndex = BehaviorSubject.seeded(0);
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

  _initShared() async =>
      _sharedPreferences = await SharedPreferences.getInstance();

  @override
  void initState() {
    _initShared();
    _messageRepo.startConnection();
    _checkLocation();
    _pages.add(const PostsPage());
    _pages.add(const PlacesPage());
    _pages.add(const DoctorPage());
    _pages.add(const ShopPage());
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
                        const SizedBox(
                          height: 10,
                        ),
                        Avatar(
                          _accountRepo.currentUserId,
                          r: 40,
                        ),
                        const SizedBox(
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
                  child: ElevatedButton(
                      onPressed: () {
                        Get.to(() => ProfilePage(
                            userId: _accountRepo.currentUserId, name: ""));
                      },
                      child: Text("Open_Profile".tr)),
                ),
                Center(
                  child: Column(
                    children: [
                      Lottie.asset('assets/wellcom.json',
                          width: 70, height: 70, repeat: true),
                      Text("${"Version".tr}1.7")
                    ],
                  ),
                ),
                if (_accountRepo.isAdmin)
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
                              left: 1, right: 1, bottom: 1),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30)),
                          child: GestureDetector(
                            onTap: () => Get.to(() => NewAdvertisementPage()),
                            child: ListTile(
                                leading: const Icon(
                                  Icons.add_circle_outline,
                                  // color: Colors.white,
                                ),
                                title: Text(
                                  'Advertisement'.tr,
                                  style: const TextStyle(fontSize: 15),
                                ),
                                trailing: const Icon(Icons.arrow_forward_ios)),
                          ),
                        ),
                        if (_accountRepo.isAdmin)
                          const SizedBox(
                            height: 20,
                          ),
                        if (_accountRepo.isAdmin)
                          Card(
                            color: Get.theme.primaryColor,
                            margin: const EdgeInsets.only(
                                left: 1, right: 1, bottom: 10),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(30)),
                            child: GestureDetector(
                              onTap: () => Get.to(() => AdminRequestsPage()),
                              child: ListTile(
                                  leading: const Icon(
                                    Icons.request_quote_outlined,
                                    // color: Colors.white,
                                  ),
                                  title: Text(
                                    'Admin_Requests'.tr,
                                    style: const TextStyle(fontSize: 15),
                                  ),
                                  trailing:
                                      const Icon(Icons.arrow_forward_ios)),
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
                              title: Text(
                                'Notification'.tr,
                                style: const TextStyle(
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
                            title: Text(
                              'Dark_mode'.tr,
                              style: const TextStyle(
                                fontSize: 15,
                              ),
                            ),
                            trailing: Obx(() => CupertinoSwitch(
                                  activeColor: Get.theme.indicatorColor,
                                  trackColor: Get.theme.highlightColor,
                                  value: isDarkMode.value,
                                  onChanged: (value) async {
                                    if (value) {
                                      Get.changeThemeMode(ThemeMode.dark);
                                      _sharedPreferences.setBool(
                                          "darkTheme", true);
                                    } else {
                                      Get.changeThemeMode(ThemeMode.light);
                                      _sharedPreferences.setBool(
                                          "darkTheme", false);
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
                              title: Text(
                                'Language'.tr,
                                style: const TextStyle(fontSize: 15),
                              ),
                              trailing: DropdownButton<String>(
                                value: Get.locale!.languageCode == 'en'
                                    ? "English"
                                    : "Deutsch",
                                // icon: const Icon(Icons.arrow_downward),
                                elevation: 16,
                                // style: const TextStyle(color: Colors.deepPurple),
                                underline: Container(
                                  height: 2,
                                  // color: Colors.deepPurpleAccent,
                                ),
                                onChanged: (String? value) {
                                  if (value != null) {
                                    if (value == "English") {
                                      var locale = const Locale('en', 'US');
                                      Get.updateLocale(locale);
                                      _sharedPreferences.setString(
                                          LOCALE, 'en');
                                    } else {
                                      var locale = const Locale('de');
                                      Get.updateLocale(locale);
                                      _sharedPreferences.setString(
                                          LOCALE, 'de');
                                    }
                                  }
                                },
                                items: [
                                  "English",
                                  "Deutsch"
                                ].map<DropdownMenuItem<String>>((String value) {
                                  return DropdownMenuItem<String>(
                                    value: value,
                                    child: Text(value),
                                  );
                                }).toList(),
                              ),
                            )),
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
                            leading: const Icon(
                              Icons.logout,
                              // color: Colors.black,
                            ),
                            onTap: () async {
                              await _accountRepo.delete();
                              Get.offAll(() => const LoginPage());
                            },
                            title: Text(
                              'Logout'.tr,
                              style: const TextStyle(
                                fontSize: 15,
                              ),
                            ),
                            // trailing: Icon(Icons.arrow_forward_ios_outlined),
                          ),
                        ),
                        const SizedBox(
                          height: 5,
                        ),
                        // Card(
                        //   color: Get.theme.primaryColor,
                        //   margin: const EdgeInsets.only(
                        //       left: 1, right: 1, bottom: 10),
                        //   shape: RoundedRectangleBorder(
                        //       borderRadius: BorderRadius.circular(30)),
                        //   child: ListTile(
                        //     leading: Icon(Icons.info),
                        //     onTap: () async {
                        //       // await _accountDao.delete();
                        //       // Navigator.of(context).push(MaterialPageRoute(
                        //       //     builder: (c) => const LoginPage()));
                        //     },
                        //     title: const Row(
                        //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        //       children: [
                        //         Text(
                        //           'Version',
                        //           style: TextStyle(
                        //             fontSize: 16,
                        //           ),
                        //         ),
                        //         Text("1.5")
                        //       ],
                        //     ),
                        //     // trailing: Icon(Icons.arrow_forward_ios_outlined),
                        //   ),
                        // ),
                        // SizedBox(
                        //   height: 10,
                        // ),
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
                      BottomNavigationBarItem(
                          icon: const Icon(CupertinoIcons.cube),
                          label: 'Post'.tr),
                      BottomNavigationBarItem(
                          icon: const Icon(CupertinoIcons.home),
                          label: 'Place'.tr),
                      BottomNavigationBarItem(
                          icon: const Icon(
                              IconData(0xf0597, fontFamily: 'MaterialIcons')),
                          label: 'Doctor'.tr),
                      BottomNavigationBarItem(
                          icon: const Icon(CupertinoIcons.shopping_cart),
                          label: 'shop'.tr)
                    ]);
              }),
        ),
      ),
    );
  }
}
