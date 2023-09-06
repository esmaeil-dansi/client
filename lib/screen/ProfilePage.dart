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

  var _fileRepo = GetIt.I.get<FileRepo>();
  var _userRepo = GetIt.I.get<UserRepo>();

  var _accountRepo = GetIt.I.get<AccountRepo>();
  var _animalRepo = GetIt.I.get<AnimalRepo>();

  final controller = Get.put(Controller());

  late Animation<double> _translateButton;

  var _translateButtonValue = (56.0).obs;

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
      begin: 56,
      end: -24,
    ).animate(CurvedAnimation(
      parent: _animationController2,
      curve: const Interval(
        0.0,
        0.5,
        curve: Curves.easeOut,
      ),
    ));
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
    curve: const Interval(
      0.00,
      1.00,
      curve: Curves.easeOut,
    ),
  ));

  final _currIndex = 1.obs;

  _animate() {
    if (_currIndex.value == 1) {
      _animationController2.forward();
    } else {
      _animationController2.reverse();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: SlideTransition(
        position: _offsetAnimation,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Obx(
              () => _translateButtonValue.value > 0
                  ? const SizedBox.shrink()
                  : Transform(
                      transform: Matrix4.translationValues(
                        0.0,
                        _translateButtonValue * 2,
                        0.0,
                      ),
                      child: const Directionality(
                        textDirection: TextDirection.rtl,
                        child: FloatingActionButton.extended(
                            label: Text("Add photo to gallery"),
                            onPressed: null,
                            backgroundColor: Colors.black12,
                            icon: Icon(
                              CupertinoIcons.person,
                              color: Colors.lightGreenAccent,
                            )),
                      ),
                    ),
            ),
            Obx(
              () => _translateButtonValue.value > 0
                  ? const SizedBox.shrink()
                  : Transform(
                      transform: Matrix4.translationValues(
                        0.0,
                        _translateButtonValue * 1.0,
                        0.0,
                      ),
                      child: const Directionality(
                        textDirection: TextDirection.rtl,
                        child: FloatingActionButton.extended(
                            label: Text("Add photo to gallery"),
                            onPressed: null,
                            backgroundColor: Colors.white10,
                            icon: Icon(CupertinoIcons.photo)),
                      ),
                    ),
            ),
            FloatingActionButton(
                backgroundColor: Colors.green,
                onPressed: _animate,
                isExtended: true,
                child: IconButton(
                  icon: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 50),
                      transitionBuilder: (child, anim) => RotationTransition(
                            turns: child.key == const ValueKey('icon1')
                                ? Tween<double>(begin: 1, end: 0.75)
                                    .animate(anim)
                                : Tween<double>(begin: 0.75, end: 1)
                                    .animate(anim),
                            child: ScaleTransition(scale: anim, child: child),
                          ),
                      child: Obx(() => _currIndex.value == 1
                          ? const Icon(Icons.camera_alt_outlined,
                              key: ValueKey('icon1'))
                          : const Icon(
                              Icons.close,
                              key: ValueKey('icon2'),
                            ))),
                  onPressed: () {
                    _animate();
                    _currIndex.update((val) {
                      _currIndex.value = val == 0 ? 1 : 0;
                    });
                  },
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
                  duration: const Duration(milliseconds: 100),
                  child: controller.offset > 230
                      ? FlexibleSpaceBar(
                          key: const Key("1"),
                          title: FutureBuilder<String?>(
                              future:
                                  _userRepo.getName(_accountRepo.currentUserId),
                              builder: (context, snapshot) {
                                return Text(snapshot.data ?? "",
                                    style: const TextStyle(fontSize: 20),
                                    textScaleFactor: 1);
                              }),
                          centerTitle: false,
                        )
                      : FlexibleSpaceBar(
                          key: const Key("2"),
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
                              Text("My friends"),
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
      offset.value = o;
    });
  }
}
