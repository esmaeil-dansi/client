import 'dart:math';

import 'package:dog_datting_client/repo/AccountRepo.dart';
import 'package:dog_datting_client/repo/UserRepo.dart';
import 'package:dog_datting_client/repo/fileRepo.dart';
import 'package:dog_datting_client/screen/CircleAvatr.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:get/get.dart';

class ProfilePage extends StatefulWidget {
  ProfilePage({Key? key}) : super(key: key);

  @override
  _ProfilePageState createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  ScrollController _scrollController = ScrollController();
  double _scrollPosition = 0;
  var offset = 0.0;

  // var count = 0.obs;

  var _fileRepo = GetIt.I.get<FileRepo>();
  var _userRepo = GetIt.I.get<UserRepo>();
  var _accountRepo = GetIt.I.get<AccountRepo>();
  ScrollController scrollController = ScrollController();

  final controller = Get.put(Controller());

  @override
  void initState() {
    scrollController.addListener(() {
      controller.chaneOffset(scrollController.offset);
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    // Controller controller = Get.put(dependency)
    return Scaffold(
      //1
      body: CustomScrollView(
        controller: scrollController,
        slivers: <Widget>[
          SliverAppBar(
              pinned: true,
              expandedHeight: 250.0,
              flexibleSpace: Obx(() => AnimatedSwitcher(
                  transitionBuilder:
                      (Widget child, Animation<double> animation) {
                    return ScaleTransition(scale: animation, child: child);
                  },
                  duration: const Duration(milliseconds: 500),
                  child: controller.offset > 150
                      ? FlexibleSpaceBar(
                          key: Key("1"),
                          title: FutureBuilder<String?>(
                              future:
                                  _userRepo.getName(_accountRepo.currentUserId),
                              builder: (context, snapshot) {
                                return Text(snapshot.data ?? "",
                                    style: TextStyle(fontSize: 20),
                                    textScaleFactor: 1);
                              }),
                          centerTitle: false,
                        )
                      : FlexibleSpaceBar(
                          key: Key("2"),
                          expandedTitleScale: 2,
                          title: Container(
                              width:max(90- controller.offset.value,60),
                              height:max(90-  controller.offset.value,60),
                              child: Avatar(
                                _accountRepo.currentUserId,
                                r: 50,
                              )),
                          centerTitle: true,
                        )))),
          //3
          SliverList(
            delegate: SliverChildBuilderDelegate(
              (_, int index) {
                return ListTile(
                  leading: Container(
                      decoration: BoxDecoration(

                          borderRadius: BorderRadius.circular(30)),
                      padding: EdgeInsets.all(8),
                      width: 100,
                      child: Placeholder()),
                  title: Obx(() =>
                      Text('Place ${controller.offset}', textScaleFactor: 2)),
                );
              },
              childCount: 1,
            ),
          ),
        ],
      ),
    );
  }
}

class Controller extends GetxController {
  var offset = 0.0.obs;

  chaneOffset(double o) {
    offset.update((val) {
      print(val);
      offset.value = o;
    });
  }
}
