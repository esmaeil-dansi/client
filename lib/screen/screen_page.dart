import 'dart:async';

import 'package:convex_bottom_bar/convex_bottom_bar.dart';
import 'package:dog_datting_client/repo/account_repo.dart';
import 'package:dog_datting_client/repo/user_repo.dart';
import 'package:dog_datting_client/repo/message_repo.dart';
import 'package:dog_datting_client/screen/chats_page.dart';
import 'package:dog_datting_client/screen/circle_avatar.dart';
import 'package:dog_datting_client/screen/doctor/doctor_page.dart';
import 'package:dog_datting_client/screen/place_page.dart';
import 'package:dog_datting_client/screen/main_drawer.dart';
import 'package:dog_datting_client/screen/post/posts_page.dart';
import 'package:dog_datting_client/screen/notification_page.dart';
import 'package:dog_datting_client/screen/shop/shop_page.dart';
import 'package:dog_datting_client/screen/search/user_search_page.dart';
import 'package:dog_datting_client/services/advertising_service.dart';
import 'package:dog_datting_client/services/firebase_service.dart';
import 'package:dog_datting_client/services/location_service.dart';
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
  final List<Widget> _pages = <Widget>[];

  final _pageController = PageController(initialPage: 0);

  final _userRepo = GetIt.I.get<UserRepo>();
  final _advertisingService = GetIt.I.get<AdvertisingService>();
  final _messageRepo = GetIt.I.get<MessageRepo>();
  final _postRepo = GetIt.I.get<PostRepo>();
  final _locationService = GetIt.I.get<LocationService>();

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
    Timer(const Duration(seconds: 3), () async {
      if (await _locationService.checkPermission()) {
        Get.bottomSheet(
          Container(
            color: Colors.white,
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Lottie.asset('assets/wellcom.json',
                      width: 60, height: 60, repeat: true),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text("enable_location_msg".tr),
                  ),
                  const SizedBox(
                    height: 50,
                  ),
                  ElevatedButton(
                      onPressed: () async {
                        Get.back();
                        if (await _locationService.shareLocation()) {
                          _postRepo.updating();
                        }
                      },
                      child: Text("enable_location".tr))
                ],
              ),
            ),
          ),
        );
      } else {
        _postRepo.updating();
      }
    });
    GetIt.I.get<FirebaseService>().init();
    super.initState();
  }

  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      drawer: MainDrawer(_scaffoldKey, () {
        setState(() {});
      }),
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
      body: PageView(
        controller: _pageController,
        physics: const NeverScrollableScrollPhysics(),
        children: List.generate(4, (index) => _pages[index]),
      ),
      extendBody: true,
      bottomNavigationBar: ConvexAppBar.builder(
          key: const Key("3"),
          backgroundColor: Get.theme.colorScheme.onInverseSurface,
          count: 5,
          onTap: (index) {
            if (index < 2) {
              _pageController.jumpToPage(index);
            } else if (index > 2) {
              _pageController.jumpToPage(index - 1);
            } else {
              Get.to(() =>  UserSearchPage());
            }
          },
          itemBuilder: ItemBuilder()),
    );
  }
}

class ItemBuilder extends DelegateBuilder {
  @override
  Widget build(BuildContext context, int index, bool active) {
    return buildItem(index, active);
  }

  @override
  bool fixed() {
    return true;
  }

  Widget buildItem(int index, bool active) {
    Widget w = const SizedBox();
    switch (index) {
      case 0:
        w = Column(
          children: [
            Icon(
              Icons.post_add_sharp,
              color: !active ? Get.theme.focusColor : null,
            ),
            Text(
              "Post".tr,
              style: TextStyle(
                  color: !active ? Get.textTheme.labelMedium!.color! : null),
            )
          ],
        );
        break;
      case 1:
        w = Column(
          children: [
            Icon(
              Icons.home,
              color: !active ? Get.theme.focusColor : null,
            ),
            Text(
              "Place".tr,
              style: TextStyle(
                  color: !active ? Get.textTheme.labelMedium!.color! : null),
            )
          ],
        );
        break;
      case 2:
        w = const Padding(
          padding: EdgeInsets.all(8.0),
          child: Column(
            children: [
              Icon(
                CupertinoIcons.search,
                size: 29,
              ),
            ],
          ),
        );
        break;
      case 3:
        w = Column(
          children: [
            Icon(
              const IconData(0xf0597, fontFamily: 'MaterialIcons'),
              color: !active ? Get.theme.focusColor : null,
            ),
            Text(
              "Doctor".tr,
              style: TextStyle(
                  color: !active ? Get.textTheme.labelMedium!.color! : null),
            )
          ],
        );
        break;
      case 4:
        w = Column(
          children: [
            Icon(
              Icons.shopping_cart,
              color: !active ? Get.theme.focusColor : null,
            ),
            Text(
              "Shop".tr,
              style: TextStyle(
                  color: !active ? Get.textTheme.labelMedium!.color! : null),
            )
          ],
        );
        break;
    }
    return Padding(
      padding: const EdgeInsets.only(top: 5),
      child: w,
    );
  }
}
