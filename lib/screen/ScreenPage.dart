import 'dart:async';

import 'package:dog_datting_client/repo/account_repo.dart';
import 'package:dog_datting_client/repo/user_repo.dart';
import 'package:dog_datting_client/repo/message_repo.dart';
import 'package:dog_datting_client/screen/ChatsPage.dart';
import 'package:dog_datting_client/screen/CircleAvatar.dart';
import 'package:dog_datting_client/screen/doctor/doctor_page.dart';
import 'package:dog_datting_client/screen/PlacePage.dart';
import 'package:dog_datting_client/screen/main_drawer.dart';
import 'package:dog_datting_client/screen/post/posts_page.dart';
import 'package:dog_datting_client/screen/NotificationPage.dart';
import 'package:dog_datting_client/screen/shop/shop_page.dart';
import 'package:dog_datting_client/services/advertising_service.dart';
import 'package:dog_datting_client/services/firebase_service.dart';
import 'package:get/get.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:get_it/get_it.dart';

import '../repo/post_repo.dart';

class ScreenPage extends StatefulWidget {
  const ScreenPage({super.key});

  @override
  State<ScreenPage> createState() => _HomePageState();
}

class _HomePageState extends State<ScreenPage> {
  final _currentIndex = 0.obs;
  final List<Widget> _pages = <Widget>[];
  final _userRepo = GetIt.I.get<UserRepo>();
  final _advertisingService = GetIt.I.get<AdvertisingService>();
  final _messageRepo = GetIt.I.get<MessageRepo>();
  final _postRepo = GetIt.I.get<PostRepo>();

  @override
  void initState() {
    _advertisingService.init();
    _messageRepo.startConnection();
    _pages.addAll([
      const PostsPage(),
      const PlacesPage(),
      const DoctorPage(),
      const ShopPage()
    ]);
    _userRepo.fetchNotifications();
    Timer(const Duration(seconds: 2), () {
      _postRepo.updating();
    });

    GetIt.I.get<FirebaseService>().init();
    super.initState();
  }

  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      drawer: MainDrawer(_scaffoldKey),
      appBar: AppBar(
        flexibleSpace: Container(),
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
                Get.to(() => const NotificationPage());
              },
              icon: Lottie.asset('assets/bell.json',
                  width: 70, height: 70, repeat: true, fit: BoxFit.contain)),
        ],
      ),
      body: Obx(() => _pages[_currentIndex.value]),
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
            child: Obx(() => BottomNavigationBar(
                    currentIndex: _currentIndex.value,
                    unselectedItemColor: Colors.blueGrey,
                    backgroundColor: Colors.blue,
                    selectedItemColor: Colors.blue,
                    onTap: (_) => _currentIndex.value = _,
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
                    ]))),
      ),
    );
  }
}
