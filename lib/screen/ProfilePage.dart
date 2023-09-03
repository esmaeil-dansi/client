import 'dart:async';
import 'dart:ffi';
import 'dart:math';

import 'package:dog_datting_client/db/Animal.dart';
import 'package:dog_datting_client/repo/AccountRepo.dart';
import 'package:dog_datting_client/repo/UserRepo.dart';
import 'package:dog_datting_client/repo/animelRepo.dart';
import 'package:dog_datting_client/repo/fileRepo.dart';
import 'package:dog_datting_client/screen/CircleAvatr.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:get/get.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({Key? key}) : super(key: key);

  @override
  _ProfilePageState createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage>
    with TickerProviderStateMixin {
  final ScrollController _scrollController = ScrollController();

  var offset = 0.0;

  var _fileRepo = GetIt.I.get<FileRepo>();
  var _userRepo = GetIt.I.get<UserRepo>();

  var _accountRepo = GetIt.I.get<AccountRepo>();
  var _animalRepo = GetIt.I.get<AnimalRepo>();

  final controller = Get.put(Controller());

  late Animation<double> _animateIcon;
  late Animation<double> _translateButton;

  var _translateButtonValue = 28.0.obs;

  late final AnimationController _animationController2 = AnimationController(
    duration: const Duration(milliseconds: 500),
    vsync: this,
  );

  late final AnimationController _animationController = AnimationController(
    duration: const Duration(milliseconds: 500),
    vsync: this,
  );

  @override
  void initState() {
    _animationController2.addListener(() {
      _translateButtonValue.update((val) {
        _translateButtonValue.value = _translateButton.value;
      });
    });
    _translateButton = Tween<double>(
      begin: 28,
      end: -28,
    ).animate(CurvedAnimation(
      parent: _animationController2,
      curve: Interval(
        0.0,
        0.75,
        curve: Curves.easeOut,
      ),
    ));
    _animateIcon =
        Tween<double>(begin: 0.0, end: 1.0).animate(_animationController2);
    _scrollController.addListener(() {
      if (_scrollController.position.maxScrollExtent -
              _scrollController.position.pixels <
          60) {
        _animationController.forward();
      } else {
        _animationController.reverse();
      }

      controller.chaneOffset(_scrollController.offset);
    });
    super.initState();
  }

  late final Animation<Offset> _offsetAnimation = Tween<Offset>(
    begin: Offset.zero,
    end: const Offset(2.0, 0.0),
  ).animate(CurvedAnimation(
    parent: _animationController,
    curve: Interval(
      0.00,
      1.00,
      curve: Curves.easeOut,
    ),
  ));
  bool isOpened = false;

  animate() {
    if (!isOpened) {
      _animationController2.forward();
    } else {
      _animationController2.reverse();
    }
    isOpened = !isOpened;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: SlideTransition(
        position: _offsetAnimation,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            // Transform(
            //   transform: Matrix4.translationValues(
            //     0.0,
            //     _translateButton.value * 3.0,
            //     0.0,
            //   ),
            //   child: Text("1"),
            // ),
            // Obx(
            //       () => Transform(
            //     transform: Matrix4.translationValues(
            //       0.0,
            //       _translateButtonValue * 2.0,
            //       0.0,
            //     ),
            //     child: Container(
            //       child: FloatingActionButton(
            //         onPressed: null,
            //         tooltip: 'Image',
            //         child: Icon(Icons.image),
            //       ),
            //     ),
            //   ),
            // ),
            Obx(
              () => Transform(
                transform: Matrix4.translationValues(
                  0.0,
                  _translateButtonValue * 2.0,
                  0.0,
                ),
                child: Column(
                  children: [
                    Container(
                      child: FloatingActionButton(
                        onPressed: null,
                        tooltip: 'Image',
                        child: Icon(Icons.image),
                      ),
                    ),
                    Container(
                      child: FloatingActionButton(
                        onPressed: null,
                        tooltip: 'd',
                        child: Icon(Icons.image),
                      ),
                    ),

                  ],
                ),
              ),
            ),
            // Transform(
            //   transform: Matrix4.translationValues(
            //     0.0,
            //     _translateButton.value,
            //     0.0,
            //   ),
            //   child: Text("3"),
            // ),
            FloatingActionButton(
                backgroundColor: Colors.green,
                onPressed: animate,
                isExtended: true,
                child: AnimatedIcon(
                  icon: AnimatedIcons.menu_close,
                  progress: _animateIcon,
                )),
          ],
        ),
      ),
      body: CustomScrollView(
        controller: _scrollController,
        slivers: <Widget>[
          SliverAppBar(
              pinned: true,
              expandedHeight: 300.0,
              backgroundColor: Colors.blueGrey,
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
                              width: max(90 - controller.offset.value, 60),
                              height: max(90 - controller.offset.value, 60),
                              child: Avatar(
                                _accountRepo.currentUserId,
                                r: 50,
                              )),
                          centerTitle: true,
                        )))),
          SliverToBoxAdapter(
            child: Container(
              color: Colors.blueGrey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: <Widget>[
                  Container(
                    width: double.infinity,
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(20.0),
                        topRight: Radius.circular(20.0),
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(10.0),
                      child: Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(3.0),
                            child: Align(
                              alignment: Alignment.topLeft,
                              child: FutureBuilder<String?>(
                                future: _userRepo
                                    .getName(_accountRepo.currentUserId),
                                builder: (c, s) {
                                  return Text(
                                    s.data ?? "",
                                    style: TextStyle(
                                        fontSize: 20,
                                        fontStyle: FontStyle.italic,
                                        fontWeight: FontWeight.bold),
                                  );
                                },
                              ),
                            ),
                          ),
                          SizedBox(
                            height: 40,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text("My Animal"),
                              GestureDetector(
                                  onTap: () {},
                                  child: Row(
                                    children: [
                                      Icon(
                                        IconData(0xe4a1,
                                            fontFamily: 'MaterialIcons'),
                                        size: 14,
                                      ),
                                      SizedBox(
                                        width: 5,
                                      ),
                                      Text("add")
                                    ],
                                  ))
                            ],
                          ),
                          StreamBuilder<List<Animal>?>(
                              stream: _animalRepo.watchAnimal(),
                              builder: (c, as) {
                                if (as.hasData && as.data != null && false) {
                                  return Text(("data"));
                                }
                                return Container(
                                  height: 60,
                                  width: double.infinity,
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    border: Border.all(color: Colors.black),
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: Center(
                                      child: Text(
                                    "you not have animal",
                                    style: TextStyle(color: Colors.black26),
                                  )),
                                );
                              }),
                          SizedBox(
                            height: 40,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text("About me"),
                              GestureDetector(
                                  onTap: () {},
                                  child: Row(
                                    children: [
                                      Icon(
                                        Icons.edit,
                                        size: 14,
                                      ),
                                      SizedBox(
                                        width: 5,
                                      ),
                                      Text("Edit")
                                    ],
                                  ))
                            ],
                          ),
                          StreamBuilder<List<Animal>?>(
                              stream: _animalRepo.watchAnimal(),
                              builder: (c, as) {
                                if (as.hasData && as.data != null && false) {
                                  return Text(("data"));
                                }
                                return Container(
                                  height: 60,
                                  width: double.infinity,
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    border: Border.all(color: Colors.black),
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: Center(
                                      child: Text(
                                    "you not have animal",
                                    style: TextStyle(color: Colors.black26),
                                  )),
                                );
                              }),
                          SizedBox(
                            height: 40,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text("My gallery"),
                              GestureDetector(
                                  onTap: () {},
                                  child: Row(
                                    children: [
                                      Icon(
                                        Icons.camera_alt_outlined,
                                        size: 14,
                                      ),
                                      SizedBox(
                                        width: 5,
                                      ),
                                      Text("Add a photo")
                                    ],
                                  ))
                            ],
                          ),
                          StreamBuilder<List<Animal>?>(
                              stream: _animalRepo.watchAnimal(),
                              builder: (c, as) {
                                if (as.hasData && as.data != null && false) {
                                  return Text(("data"));
                                }
                                return Container(
                                  height: 80,
                                  width: double.infinity,
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    border: Border.all(color: Colors.black),
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: Center(
                                      child: Text(
                                    "you not have animal",
                                    style: TextStyle(color: Colors.black26),
                                  )),
                                );
                              }),
                          SizedBox(
                            height: 40,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text("My interests"),
                              GestureDetector(
                                  onTap: () {},
                                  child: Row(
                                    children: [
                                      Icon(
                                        Icons.edit,
                                        size: 14,
                                      ),
                                      SizedBox(
                                        width: 5,
                                      ),
                                      Text("Edit")
                                    ],
                                  ))
                            ],
                          ),
                          StreamBuilder<List<Animal>?>(
                              stream: _animalRepo.watchAnimal(),
                              builder: (c, as) {
                                if (as.hasData && as.data != null && false) {
                                  return Text(("data"));
                                }
                                return Container(
                                  height: 80,
                                  width: double.infinity,
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    border: Border.all(color: Colors.black),
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: Center(
                                      child: Text(
                                    "you not have animal",
                                    style: TextStyle(color: Colors.black26),
                                  )),
                                );
                              }),
                          SizedBox(
                            height: 40,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text("My posts"),
                              GestureDetector(
                                  onTap: () {},
                                  child: Row(
                                    children: [
                                      Icon(
                                        Icons.edit,
                                        size: 14,
                                      ),
                                      SizedBox(
                                        width: 5,
                                      ),
                                      Text("Edit")
                                    ],
                                  ))
                            ],
                          ),
                          StreamBuilder<List<Animal>?>(
                              stream: _animalRepo.watchAnimal(),
                              builder: (c, as) {
                                if (as.hasData && as.data != null && false) {
                                  return Text(("data"));
                                }
                                return Container(
                                  height: 80,
                                  width: double.infinity,
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    border: Border.all(color: Colors.black),
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: Center(
                                      child: Text(
                                    "you not have animal",
                                    style: TextStyle(color: Colors.black26),
                                  )),
                                );
                              }),
                          SizedBox(
                            height: 80,
                          )
                        ],
                      ),
                    ),
                  ),
                ],
              ),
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
