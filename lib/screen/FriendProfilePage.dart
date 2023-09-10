import 'dart:io';
import 'dart:math';

import 'package:dog_datting_client/db/Animal.dart';
import 'package:dog_datting_client/db/Gallery.dart';
import 'package:dog_datting_client/db/Post.dart';
import 'package:dog_datting_client/db/User.dart';
import 'package:dog_datting_client/repo/UserRepo.dart';
import 'package:dog_datting_client/repo/animelRepo.dart';
import 'package:dog_datting_client/repo/fileRepo.dart';
import 'package:dog_datting_client/repo/postRepo.dart';
import 'package:dog_datting_client/screen/ChatPage.dart';
import 'package:dog_datting_client/screen/CircleAvatr.dart';
import 'package:animate_gradient/animate_gradient.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:get/get.dart';
import 'package:flutter_image_slideshow/flutter_image_slideshow.dart';
import 'package:shimmer/shimmer.dart';

class FriendProfilePage extends StatefulWidget {
  final User user;

  const FriendProfilePage({required this.user, Key? key}) : super(key: key);

  @override
  _FriendProfilePageState createState() => _FriendProfilePageState();
}

class _FriendProfilePageState extends State<FriendProfilePage>
    with TickerProviderStateMixin {
  final ScrollController _scrollController = ScrollController();

  final _fileRepo = GetIt.I.get<FileRepo>();
  final _userRepo = GetIt.I.get<UserRepo>();

  final _animalRepo = GetIt.I.get<AnimalRepo>();
  final _postRepo = GetIt.I.get<PostRepo>();

  final controller = Get.put(NewController());

  late Animation<double> _translateButton;

  final _translateButtonValue = (56.0).obs;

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
            FloatingActionButton(
                backgroundColor: Colors.indigo,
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
                      child: const Icon(
                        CupertinoIcons.chat_bubble,
                        key: ValueKey('icon2'),
                      )),
                  onPressed: () {
                    Get.to(() => ChatPage(chatId: widget.user.userId));
                  },
                )),
          ],
        ),
      ),
      body: CustomScrollView(
        controller: _scrollController,
        slivers: <Widget>[
          // SliverAppBar(
          // expandedHeight: 250.0,
          // flexibleSpace: FlexibleSpaceBar(
          //   title: Text('Goa', textScaleFactor: 1),
          //   background: Image.asset(
          //     'assets/images/beach.png',
          //     fit: BoxFit.fill,
          //   ),
          // )),
          SliverAppBar(
              // leading: controller.offset > 240 ? IconButton(onPressed: (){}, icon: Icon(Icons.arrow_back_ios)) : const SizedBox.shrink(),
              pinned: true,
              expandedHeight: 300.0,
              backgroundColor: Colors.blueAccent,
              flexibleSpace: Obx(() => controller.offset > 240
                  ? FlexibleSpaceBar(
                      title: Text(widget.user.name ?? "", textScaleFactor: 1),
                    )
                  : FlexibleSpaceBar(
                      key: const Key("1"),
                      titlePadding:
                          controller.offset > 240 ? null : EdgeInsets.zero,
                      expandedTitleScale: 1.6,
                      collapseMode: CollapseMode.pin,
                      title: AnimateGradient(
                        primaryColors: [
                          Colors.greenAccent,
                          Colors.green.shade100,
                          Colors.white,
                        ],
                        secondaryColors: const [
                          Colors.greenAccent,
                          Colors.blueAccent,
                          Colors.white,
                        ],
                        child: Stack(
                          children: [
                            Obx(() => Positioned(
                                  bottom: -controller.offset.value / 2,
                                  left: 0,
                                  right: 0,
                                  child: Center(
                                    child: Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: SizedBox(
                                          width: max(
                                              120 - controller.offset.value,
                                              150),
                                          height: max(
                                              125 - controller.offset.value,
                                              150),
                                          child: Avatar(
                                            widget.user.userId,
                                            r: 60,
                                          )),
                                    ),
                                  ),
                                )),
                            // SizedBox(height: 20,)
                          ],
                        ),
                      ),
                      centerTitle: true,
                    ))),
          SliverToBoxAdapter(
            child: Container(
                color: Colors.white,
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
                        padding: const EdgeInsets.only(left: 10, right: 10),
                        child: Column(
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(3.0),
                              child: Align(
                                alignment: Alignment.topLeft,
                                child: Text(
                                  widget.user.name ?? "",
                                  style: const TextStyle(
                                      fontSize: 20,
                                      fontStyle: FontStyle.italic,
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                            ),
                            const SizedBox(
                              height: 20,
                            ),
                            _buildSection(
                              title: "Animals",
                              body: StreamBuilder<List<Animal>?>(
                                  stream: _animalRepo
                                      .watchAllAnimal(widget.user.userId),
                                  builder: (c, as) {
                                    if (as.hasData &&
                                        as.data != null &&
                                        as.data!.isNotEmpty) {
                                      return LimitedBox(
                                        maxHeight: 290,
                                        child: ListView.builder(
                                            scrollDirection: Axis.horizontal,
                                            itemCount: as.data!.length,
                                            shrinkWrap: true,
                                            itemBuilder: (c, i) {
                                              return _buildAnimalUi(
                                                  as.data![i]);
                                            }),
                                      );
                                    }
                                    return Container(
                                      height: 60,
                                      width: double.infinity,
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        border: Border.all(color: Colors.black),
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      child: const Center(
                                          child: Text(
                                        "Not have animal",
                                        style: TextStyle(color: Colors.black26),
                                      )),
                                    );
                                  }),
                            ),
                            _buildSection(
                              title: "About",
                              body: Container(
                                height: 60,
                                width: double.infinity,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  border: Border.all(color: Colors.black),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: widget.user.info != null &&
                                        widget.user.info!.isNotEmpty
                                    ? Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: Text(
                                          widget.user.info!,
                                          style: const TextStyle(
                                              color: Colors.black),
                                        ),
                                      )
                                    : const Center(
                                        child: Text(
                                        "your description",
                                        style: TextStyle(color: Colors.black),
                                      )),
                              ),
                            ),
                            StreamBuilder<List<Gallery>?>(
                                stream:
                                    _userRepo.watchGallery(widget.user.userId),
                                builder: (context, snapshot) {
                                  return _buildSection(
                                    title: "Gallery",
                                    body: snapshot.hasData &&
                                            snapshot.data != null &&
                                            snapshot.data!.isNotEmpty
                                        ? LimitedBox(
                                            maxHeight: 200,
                                            child: ListView.builder(
                                                scrollDirection:
                                                    Axis.horizontal,
                                                itemCount:
                                                    snapshot.data!.length,
                                                itemBuilder: (c, index) {
                                                  return _buildGalleryUi(
                                                      snapshot.data![index]);
                                                }),
                                          )
                                        : Container(
                                            height: 60,
                                            width: double.infinity,
                                            decoration: BoxDecoration(
                                              color: Colors.white,
                                              border: Border.all(
                                                  color: Colors.black),
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                            ),
                                            child: const Center(
                                                child: Text(
                                              "Gallery is empty",
                                              style: TextStyle(
                                                  color: Colors.black26),
                                            )),
                                          ),
                                  );
                                }),
                            _buildSection(
                              title: "Interests",
                              body: widget.user.interests?.isNotEmpty ?? false
                                  ? Container(
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        border: Border.all(color: Colors.black),
                                        borderRadius: BorderRadius.circular(5),
                                      ),
                                      child: Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: LimitedBox(
                                          maxHeight: 100,
                                          child: ListView.builder(
                                              itemCount:
                                                  widget.user.interests!.length,
                                              itemBuilder: (c, index) {
                                                return Text(widget
                                                    .user.interests![index]);
                                              }),
                                        ),
                                      ),
                                    )
                                  : Container(
                                      height: 60,
                                      width: double.infinity,
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        border: Border.all(color: Colors.black),
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      child: const Center(
                                          child: Text(
                                        "Not have interests",
                                        style: TextStyle(color: Colors.black26),
                                      )),
                                    ),
                            ),
                            _buildSection(
                              title: "Posts",
                              body: StreamBuilder<List<Post>?>(
                                  stream: _postRepo
                                      .watchMyPosts(widget.user.userId),
                                  builder: (c, as) {
                                    if (as.hasData &&
                                        as.data != null &&
                                        as.data!.isNotEmpty) {
                                      return LimitedBox(
                                        maxHeight: 200,
                                        maxWidth: double.infinity,
                                        child: ListView.builder(
                                            scrollDirection: Axis.horizontal,
                                            itemCount: as.data!.length,
                                            itemBuilder: (c, index) {
                                              return SizedBox(
                                                  width: 250,
                                                  child: _buildPostUi(
                                                      as.data![index]));
                                            }),
                                      );
                                    }
                                    return Container(
                                      height: 60,
                                      width: double.infinity,
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        border: Border.all(color: Colors.black),
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      child: const Center(
                                          child: Text(
                                        "Not have a post",
                                        style: TextStyle(color: Colors.black26),
                                      )),
                                    );
                                  }),
                            ),
                            const SizedBox(
                              height: 50,
                            )
                          ],
                        ),
                      ),
                    ),
                  ],
                )),
          ),
        ],
      ),
    );
  }

  Widget _buildSection({
    required String title,
    required Widget body,
  }) {
    return Padding(
      padding: const EdgeInsets.only(top: 17),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        // mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(title),
            ],
          ),
          const SizedBox(
            height: 3,
          ),
          body
        ],
      ),
    );
  }

  Widget _buildGalleryUi(Gallery gallery) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 5),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(5),
          border: Border.all(
            //<-- SEE HERE
            width: 1,
          ),
        ),
        child: gallery.fileInfo.startsWith("http")
            ? Image.network(gallery.fileInfo)
            : Stack(
                alignment: Alignment.center,
                children: [
                  ClipRRect(
                      borderRadius: BorderRadius.circular(5),
                      child: Image.file(File(gallery.fileInfo))),
                  const Center(
                    child: CircularProgressIndicator(),
                  )
                ],
              ),
      ),
    );
  }

  Widget _buildPostUi(Post post) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(5),
          border: Border.all(
            //<-- SEE HERE
            width: 1,
          ),
        ),
        child: ImageSlideshow(
          autoPlayInterval: 4000,
          isLoop: true,
          children: post.fileUuids
              .map((e) => ClipRRect(
                  borderRadius: BorderRadius.circular(5),
                  child: FutureBuilder<File?>(
                    future: _fileRepo.getFile(e),
                    builder: (c, f) {
                      if (f.hasData && f.data != null) {
                        return Image(
                          image: Image.file(f.data!).image,
                          fit: BoxFit.fill,
                        );
                      }
                      return _buildLoader();
                    },
                  )))
              .toList(),
        ),
      ),
    );
  }

  Widget _buildFriendPage(User user) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.black),
        borderRadius: BorderRadius.circular(5),
      ),
      child: Padding(
        padding: const EdgeInsets.all(4.0),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Avatar(
              user.userId,
              r: 17,
            ),
            SizedBox(
              width: 5,
            ),
            Text(
              user.name ?? "",
              style: TextStyle(fontSize: 16),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildAnimalUi(Animal animal) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Container(
        // alignment: Alignment.topLeft,
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(color: Colors.black),
          borderRadius: BorderRadius.circular(5),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            animal.id == 0
                ? Stack(
                    fit: StackFit.passthrough,
                    alignment: Alignment.center,
                    children: [
                      Image.file(
                        File(
                          animal.avatarId,
                        ),
                        height: 180,
                        fit: BoxFit.fill,
                        width: 220,
                      ),
                      const Align(
                        alignment: Alignment.center,
                        child: Center(child: CircularProgressIndicator()),
                      )
                    ],
                  )
                : Image.network(animal.avatarId),
            Padding(
              padding: const EdgeInsets.only(
                top: 10,
                left: 3,
              ),
              child: Text(
                animal.name,
                style: const TextStyle(color: Colors.black, fontSize: 18),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(
                top: 10,
                left: 3,
              ),
              child: Text(
                "${animal.type}\n${animal.sex.name},${animal.breed}\n${animal.birthDay}",
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildLoader() {
    return Shimmer.fromColors(
      baseColor: Colors.blueGrey,
      highlightColor: Colors.blueGrey.shade100,
      child: Container(
        decoration: BoxDecoration(
            color: Colors.blueGrey, borderRadius: BorderRadius.circular(5)),
        width: 200.0,
        height: 150.0,
        child: const SizedBox(
          width: 200.0,
          height: 150.0,
        ),
      ),
    );
  }
}

class NewController extends GetxController {
  var offset = 0.0.obs;

  chaneOffset(double o) {
    offset.update((val) {
      offset.value = o;
    });
  }
}
