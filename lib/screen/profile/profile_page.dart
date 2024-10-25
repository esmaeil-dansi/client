import 'dart:math';

import 'package:dog_datting_client/db/Animal.dart';
import 'package:dog_datting_client/db/AnimalType.dart';
import 'package:dog_datting_client/db/Gallery.dart';
import 'package:dog_datting_client/db/Post.dart';
import 'package:dog_datting_client/db/User.dart';
import 'package:dog_datting_client/repo/account_repo.dart';
import 'package:dog_datting_client/repo/user_repo.dart';
import 'package:dog_datting_client/repo/animel_repo.dart';
import 'package:dog_datting_client/repo/file_repo.dart';
import 'package:dog_datting_client/repo/post_repo.dart';
import 'package:dog_datting_client/screen/about_me_page.dart';
import 'package:dog_datting_client/screen/add_friend_page.dart';
import 'package:dog_datting_client/screen/circle_avatar.dart';
import 'package:dog_datting_client/screen/profile/friend_profile_page.dart';
import 'package:dog_datting_client/screen/Interests_page.dart';
import 'package:dog_datting_client/screen/profile/gallery_page.dart';
import 'package:dog_datting_client/screen/profile/new_animal_first_page.dart';
import 'package:dog_datting_client/screen/new_post_page.dart';
import 'package:animate_gradient/animate_gradient.dart';
import 'package:dog_datting_client/screen/gallery_comment.dart';
import 'package:dog_datting_client/screen/profile/animalProfile/animal_profile.dart';
import 'package:dog_datting_client/screen/shared/file_ui.dart';
import 'package:dog_datting_client/screen/shared/image_uI.dart';
import 'package:dog_datting_client/utils/date.dart';
import 'package:dog_datting_client/utils/selecImageButtomSheet.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:get/get.dart';
import 'package:multi_select_flutter/multi_select_flutter.dart';
import 'package:flutter_image_slideshow/flutter_image_slideshow.dart';

class ProfilePage extends StatefulWidget {
  final String userId;
  final String name;

  const ProfilePage({required this.userId, required this.name, Key? key})
      : super(key: key);

  @override
  _ProfilePageState createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage>
    with TickerProviderStateMixin {
  final ScrollController _scrollController = ScrollController();
  var offset = 0.0.obs;
  final _userRepo = GetIt.I.get<UserRepo>();

  final _accountRepo = GetIt.I.get<AccountRepo>();
  final _animalRepo = GetIt.I.get<AnimalRepo>();
  final _postRepo = GetIt.I.get<PostRepo>();
  final _fileRepo = GetIt.I.get<FileRepo>();

  final _startSetAvatar = false.obs;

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
    _userRepo.fetchProfile(_accountRepo.currentUserId);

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

      offset.update((v) => offset.value = _scrollController.offset);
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
                      child: Directionality(
                        textDirection: TextDirection.rtl,
                        child: FloatingActionButton.extended(
                            label: Text("change profile".tr),
                            onPressed: () {
                              _animate();
                              _currIndex.update((val) {
                                _currIndex.value = val == 0 ? 1 : 0;
                              });
                              showSelectImage(setAvatar: true);
                            },
                            // backgroundColor: Get.theme.,
                            icon: const Icon(
                              CupertinoIcons.person,
                              color: Colors.white,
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
                      child: Directionality(
                        textDirection: TextDirection.rtl,
                        child: FloatingActionButton.extended(
                            label: Text("Add_photo_to_gallery".tr),
                            onPressed: () {
                              _animate();
                              _currIndex.update((val) {
                                _currIndex.value = val == 0 ? 1 : 0;
                              });
                              showSelectImage(setAvatar: false);
                            },
                            // backgroundColor: Colors.blueAccent,
                            icon: const Icon(CupertinoIcons.photo)),
                      ),
                    ),
            ),
            FloatingActionButton(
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
              pinned: false,
              bottom: PreferredSize(
                preferredSize: const Size.fromHeight(25.0),
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(30),
                      topRight: Radius.circular(30),
                    ),
                    color: Get.theme.colorScheme.background,
                  ),
                  child: const Center(
                    child: SizedBox(
                      height: 25,
                    ),
                  ),
                ),
              ),
              expandedHeight: 300.0,
              backgroundColor: Colors.black12,
              flexibleSpace: Obx(() => offset > 300
                  ? const SizedBox.shrink()
                  : FlexibleSpaceBar(
                      key: const Key("1"),
                      titlePadding: offset > 300 ? null : EdgeInsets.zero,
                      expandedTitleScale: 1.4,
                      collapseMode: CollapseMode.pin,
                      title: offset > 300
                          ? const SizedBox.shrink()
                          : GestureDetector(
                              onTap: () {
                                showSelectImage(setAvatar: true);
                              },
                              child: AnimateGradient(
                                primaryColors: [
                                  Get.theme.primaryColor.withOpacity(0.8),
                                  Get.theme.primaryColor.withOpacity(0.5),
                                  Get.theme.primaryColor.withOpacity(0.1),
                                ],
                                secondaryColors: [
                                  Get.theme.primaryColor.withOpacity(0.1),
                                  Get.theme.primaryColor.withOpacity(0.5),
                                  Get.theme.primaryColor.withOpacity(0.8),
                                ],
                                child: Stack(
                                  children: [
                                    Positioned(
                                      bottom: -offset.value / 2,
                                      left: 0,
                                      right: 0,
                                      child: Center(
                                        child: Padding(
                                          padding: const EdgeInsets.all(8.0),
                                          child: SizedBox(
                                              width:
                                                  max(120 - offset.value, 150),
                                              height:
                                                  max(125 - offset.value, 200),
                                              child: Stack(
                                                alignment: Alignment.center,
                                                children: [
                                                  Avatar(
                                                    _accountRepo.currentUserId,
                                                    r: 60,
                                                  ),
                                                  Obx(() => _startSetAvatar
                                                          .isTrue
                                                      ? CircularProgressIndicator()
                                                      : SizedBox.shrink())
                                                ],
                                              )),
                                        ),
                                      ),
                                    )
                                  ],
                                ),
                              ),
                            ),
                      centerTitle: offset < 240,
                    ))),
          SliverToBoxAdapter(
            child: Stack(
              children: [
                StreamBuilder<User?>(
                    stream: _userRepo.watchUser(_accountRepo.currentUserId),
                    builder: (context, userSnapshot) {
                      User user = userSnapshot.data ??
                          User(userId: widget.userId, name: widget.name);
                      return Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: <Widget>[
                          Padding(
                            padding: const EdgeInsets.only(left: 10, right: 10),
                            child: Column(
                              children: [
                                Padding(
                                  padding: const EdgeInsets.all(3.0),
                                  child: Align(
                                    alignment: Alignment.topLeft,
                                    child: Text(
                                      user.name ?? "",
                                      style: const TextStyle(
                                          fontSize: 20,
                                          fontStyle: FontStyle.italic,
                                          fontWeight: FontWeight.bold),
                                    ),
                                  ),
                                ),
                                const SizedBox(
                                  height: 10,
                                ),
                                _buildSection(
                                    title: "My_Animal".tr,
                                    buttonText: "Add".tr,
                                    body: StreamBuilder<List<Animal>?>(
                                        stream: _animalRepo.watchMyAnimal(),
                                        builder: (c, as) {
                                          if (as.hasData &&
                                              as.data != null &&
                                              as.data!.isNotEmpty) {
                                            return LimitedBox(
                                              maxHeight: 330,
                                              child: ListView.builder(
                                                  scrollDirection:
                                                      Axis.horizontal,
                                                  itemCount: as.data!.length,
                                                  shrinkWrap: true,
                                                  itemBuilder: (c, i) {
                                                    return buildAnimalUi(
                                                        as.data![i]);
                                                  }),
                                            );
                                          }
                                          return Container(
                                            height: 60,
                                            width: double.infinity,
                                            decoration: BoxDecoration(
                                              color: Get.theme.focusColor,
                                              border: Border.all(
                                                  color: Get.theme.cardColor),
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                            ),
                                            child: Center(
                                                child: Text(
                                              "you_not_have_animal".tr,
                                            )),
                                          );
                                        }),
                                    iconData: const IconData(0xe4a1,
                                        fontFamily: 'MaterialIcons'),
                                    onTap: () =>
                                        Get.to(() => NewAnimalFirstPage())),
                                _buildSection(
                                    title: "About_me".tr,
                                    buttonText: "Edit".tr,
                                    body: Container(
                                      height: 60,
                                      width: double.infinity,
                                      decoration: BoxDecoration(
                                        color: Get.theme.focusColor,
                                        border: Border.all(
                                            color: Get.theme.cardColor),
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      child: user.info != null &&
                                              user.info!.isNotEmpty
                                          ? Padding(
                                              padding:
                                                  const EdgeInsets.all(8.0),
                                              child: Text(
                                                user.info!,
                                              ),
                                            )
                                          : Center(
                                              child: Text(
                                              "your_description".tr,
                                            )),
                                    ),
                                    iconData: Icons.edit,
                                    onTap: () => Get.to(() => AboutMePage(
                                          text: user.info ?? "",
                                        ))),
                                StreamBuilder<List<Gallery>?>(
                                    stream: _userRepo.watchGallery(
                                        _accountRepo.currentUserId),
                                    builder: (context, snapshot) {
                                      return _buildSection(
                                          title: "My_gallery".tr,
                                          buttonText: "Add_a_photo".tr,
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
                                                            snapshot
                                                                .data![index]);
                                                      }),
                                                )
                                              : Container(
                                                  height: 60,
                                                  width: double.infinity,
                                                  decoration: BoxDecoration(
                                                    color: Get.theme.focusColor,
                                                    border: Border.all(
                                                        color: Get
                                                            .theme.cardColor),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            10),
                                                  ),
                                                  child: Center(
                                                      child: Text(
                                                    "your_gallery_is_empty".tr,
                                                  )),
                                                ),
                                          iconData: Icons.camera_alt,
                                          onTap: () {
                                            showSelectImage();
                                          });
                                    }),
                                const SizedBox(
                                  height: 10,
                                ),
                                Container(
                                  decoration: BoxDecoration(
                                      border: Border.all(
                                          color: Get.theme.primaryColor),
                                      borderRadius: BorderRadius.circular(12)),
                                  child: Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Column(
                                      children: [
                                        const SizedBox(
                                          height: 15,
                                        ),
                                        MultiSelectDialogField<AnimalType>(
                                          initialValue: user.certified ?? [],
                                          decoration: BoxDecoration(
                                              border: Border.all(),
                                              borderRadius:
                                                  BorderRadius.circular(8)),
                                          cancelText: Text("cancel".tr),
                                          confirmText: Text("ok".tr),
                                          buttonIcon:
                                              const Icon(Icons.arrow_drop_down),
                                          buttonText:
                                              Text("i_am_a_certified".tr),
                                          title: Text("i_am_a_certified".tr),
                                          items: AnimalType.values
                                              .map((e) => MultiSelectItem(
                                                  e, e.name.toLowerCase()))
                                              .toList(),
                                          listType: MultiSelectListType.CHIP,
                                          onConfirm: (values) =>
                                              _userRepo.updateCertified(
                                                  user..certified = values),
                                        ),
                                        const SizedBox(
                                          height: 10,
                                        ),
                                        MultiSelectDialogField<AnimalType>(
                                          initialValue: user.casually ?? [],
                                          decoration: BoxDecoration(
                                              border: Border.all(),
                                              borderRadius:
                                                  BorderRadius.circular(8)),
                                          cancelText: Text("cancel".tr),
                                          confirmText: Text("ok".tr),
                                          buttonIcon:
                                              const Icon(Icons.arrow_drop_down),
                                          buttonText: Text("i_am_casually".tr),
                                          title: Text("i_am_casually".tr),
                                          items: AnimalType.values
                                              .map((e) => MultiSelectItem(
                                                  e, e.name.toLowerCase()))
                                              .toList(),
                                          listType: MultiSelectListType.CHIP,
                                          onSaved: (v) {
                                            _userRepo.updateCasually(
                                                user..casually = v);
                                          },
                                          onConfirm: (values) =>
                                              _userRepo.updateCasually(
                                                  user..casually = values),
                                        ),
                                        const SizedBox(
                                          height: 20,
                                        ),
                                        InputDecorator(
                                          decoration: InputDecoration(
                                              border: OutlineInputBorder(
                                                borderSide: const BorderSide(
                                                    width: 3,
                                                    color: Colors.red),
                                                //<-- SEE HERE
                                                borderRadius:
                                                    BorderRadius.circular(5.0),
                                              ),
                                              labelText:
                                                  "for_my_pet_i_look_for".tr),
                                          child: Column(
                                            children: [
                                              Row(
                                                children: [
                                                  IconButton(
                                                      onPressed: () {
                                                        _userRepo.updateLook(
                                                            user
                                                              ..mate =
                                                                  !user.mate);
                                                      },
                                                      icon: Icon(user.mate
                                                          ? Icons.check_box
                                                          : Icons
                                                              .check_box_outline_blank)),
                                                  Text("Mate".tr)
                                                ],
                                              ),
                                              Row(
                                                children: [
                                                  IconButton(
                                                      onPressed: () {
                                                        _userRepo.updateLook(
                                                            user
                                                              ..walk =
                                                                  !user.walk);
                                                      },
                                                      icon: Icon(user.walk
                                                          ? Icons.check_box
                                                          : Icons
                                                              .check_box_outline_blank)),
                                                  Text("Walk".tr)
                                                ],
                                              ),
                                              Row(
                                                children: [
                                                  IconButton(
                                                      onPressed: () {
                                                        _userRepo.updateLook(user
                                                          ..playingPartner = !user
                                                              .playingPartner);
                                                      },
                                                      icon: Icon(user
                                                              .playingPartner
                                                          ? Icons.check_box
                                                          : Icons
                                                              .check_box_outline_blank)),
                                                  Text("playing_partner".tr)
                                                ],
                                              )
                                            ],
                                          ),
                                        )
                                      ],
                                    ),
                                  ),
                                ),
                                _buildSection(
                                    title: "My_friends".tr,
                                    buttonText: "Add_a_friends".tr,
                                    body: StreamBuilder<List<User>?>(
                                        stream: _userRepo.watchFriends(),
                                        builder: (c, as) {
                                          if (as.hasData &&
                                              as.data != null &&
                                              as.data!.isNotEmpty) {
                                            as.data!.removeWhere((element) =>
                                                element.userId ==
                                                _accountRepo.currentUserId);
                                            return Container(
                                              decoration: BoxDecoration(
                                                color: Get.theme.focusColor,
                                                border: Border.all(
                                                    color: Get.theme.cardColor),
                                                borderRadius:
                                                    BorderRadius.circular(5),
                                              ),
                                              child: Padding(
                                                padding:
                                                    const EdgeInsets.all(8.0),
                                                child: LimitedBox(
                                                  maxHeight: 100,
                                                  child: GridView.builder(
                                                      gridDelegate:
                                                          const SliverGridDelegateWithFixedCrossAxisCount(
                                                        crossAxisCount: 2,
                                                        childAspectRatio: 4,
                                                      ),
                                                      itemCount:
                                                          as.data!.length,
                                                      itemBuilder: (c, index) {
                                                        return _buildFriendPage(
                                                            as.data![index]);
                                                      }),
                                                ),
                                              ),
                                            );
                                          }
                                          return Container(
                                            height: 60,
                                            width: double.infinity,
                                            decoration: BoxDecoration(
                                              color: Get.theme.focusColor,
                                              border: Border.all(
                                                  color: Get.theme.cardColor),
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                            ),
                                            child: Center(
                                                child: Text(
                                              "you_not_have_friend".tr,
                                            )),
                                          );
                                        }),
                                    iconData: Icons.edit,
                                    onTap: () =>
                                        Get.to(() => const AddFriendPage())),
                                _buildSection(
                                    title: "My_interests".tr,
                                    buttonText: "Edit".tr,
                                    body: user.interests?.isNotEmpty ?? false
                                        ? Container(
                                            decoration: BoxDecoration(
                                              color: Get.theme.focusColor,
                                              border: Border.all(
                                                  color: Get.theme.cardColor),
                                              borderRadius:
                                                  BorderRadius.circular(5),
                                            ),
                                            child: Padding(
                                              padding:
                                                  const EdgeInsets.all(8.0),
                                              child: LimitedBox(
                                                maxHeight: 100,
                                                child: GridView.builder(
                                                    gridDelegate:
                                                        const SliverGridDelegateWithFixedCrossAxisCount(
                                                            crossAxisCount: 2,
                                                            childAspectRatio: 4,
                                                            mainAxisSpacing:
                                                                12.0),
                                                    itemCount:
                                                        user.interests?.length,
                                                    itemBuilder: (c, index) {
                                                      return Padding(
                                                        padding:
                                                            const EdgeInsets
                                                                .symmetric(
                                                                horizontal: 3),
                                                        child: Container(
                                                          decoration:
                                                              BoxDecoration(
                                                            color: Get.theme
                                                                .primaryColor,
                                                            border: Border.all(
                                                                color: Colors
                                                                    .white),
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        7),
                                                          ),
                                                          child: Center(
                                                            child: Text(
                                                              user.interests![
                                                                  index],
                                                              style: const TextStyle(
                                                                  color: Colors
                                                                      .white),
                                                            ),
                                                          ),
                                                        ),
                                                      );
                                                    }),
                                              ),
                                            ),
                                          )
                                        : Container(
                                            height: 60,
                                            width: double.infinity,
                                            decoration: BoxDecoration(
                                              color: Get.theme.focusColor,
                                              border: Border.all(
                                                  color: Get.theme.cardColor),
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                            ),
                                            child: Center(
                                                child: Text(
                                              "you_not_have_interests".tr,
                                              // style: TextStyle(
                                              //     color: Colors.black26),
                                            )),
                                          ),
                                    iconData: Icons.edit,
                                    onTap: () => Get.to(() => InterestsPage(
                                          user: user,
                                        ))),
                                _buildSection(
                                    title: "My_posts".tr,
                                    buttonText: "Add_new_post".tr,
                                    body: StreamBuilder<List<Post>?>(
                                        stream: _postRepo.watchMyPosts(
                                            _accountRepo.currentUserId),
                                        builder: (c, as) {
                                          if (as.hasData &&
                                              as.data != null &&
                                              as.data!.isNotEmpty) {
                                            return LimitedBox(
                                              maxHeight: 200,
                                              maxWidth: double.infinity,
                                              child: ListView.builder(
                                                  scrollDirection:
                                                      Axis.horizontal,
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
                                              // color: Colors.white,
                                              border: Border.all(
                                                  color: Colors.black),
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                            ),
                                            child: Center(
                                                child: Text(
                                              "you_not_have_a_post".tr,
                                            )),
                                          );
                                        }),
                                    iconData: Icons.edit,
                                    onTap: () =>
                                        Get.to(() => const NewPostPage())),
                                const SizedBox(
                                  height: 200,
                                )
                              ],
                            ),
                          ),
                        ],
                      );
                    }),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Future<void> showSelectImage({bool setAvatar = false}) async {
    showSelectImageBottomSheet((path) async {
      if (setAvatar) {
        _startSetAvatar.value = true;
        await _fileRepo.uploadAvatar(path.first, _accountRepo.currentUserId);
        _startSetAvatar.value = false;
      } else {
        Get.to(() => GalleryComment(
              filePath: path.first,
              owner: _accountRepo.currentUserId,
            ));
      }
    });
  }

  Widget _buildSection(
      {required String title,
      required String buttonText,
      required Widget body,
      required IconData iconData,
      required Function onTap}) {
    return Padding(
      padding: const EdgeInsets.only(top: 17),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: const TextStyle(fontSize: 13),
              ),
              GestureDetector(
                  behavior: HitTestBehavior.translucent,
                  onTap: () => onTap(),
                  child: Row(
                    children: [
                      Icon(
                        iconData,
                        size: 21,
                      ),
                      const SizedBox(
                        width: 5,
                      ),
                      Text(
                        buttonText,
                        style: const TextStyle(
                          fontSize: 16,
                        ),
                      )
                    ],
                  ))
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
    return GestureDetector(
      onTap: () {
        if (gallery.id > 0) Get.to(() => GalleryPage(gallery: gallery));
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 5),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(5),
            border: Border.all(
              //<-- SEE HERE
              width: 1,
            ),
          ),
          child: Stack(
            alignment: Alignment.center,
            children: [
              ClipRRect(
                  borderRadius: BorderRadius.circular(5),
                  child: FileUi(
                    gallery.fileInfo,
                  )),
              if (gallery.id == 0)
                const Center(
                  child: CircularProgressIndicator(),
                )
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPostUi(Post post) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(5),
              border: Border.all(
                //<-- SEE HERE
                width: 1,
              ),
            ),
            child: ImageSlideshow(
              autoPlayInterval: 0,
              isLoop: false,
              children: post.fileUuids.map((e) => FileUi(e)).toList(),
            ),
          ),
          Align(
            alignment: Alignment.bottomRight,
            child: Padding(
              padding: const EdgeInsets.all(5.0),
              child: Container(
                decoration: BoxDecoration(
                    color: Colors.white38,
                    borderRadius: BorderRadius.circular(60)),
                child: IconButton(
                  icon: const Icon(
                    CupertinoIcons.delete,
                    color: Colors.red,
                  ),
                  onPressed: () => _postRepo.deletePost(post),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFriendPage(User user) {
    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTap: () {
        Get.to(() => FriendProfilePage(
              user: user,
            ));
      },
      child: Padding(
        padding: const EdgeInsets.all(4.0),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              decoration: BoxDecoration(
                // color: Colors.white,
                border: Border.all(color: Get.theme.primaryColor),
                borderRadius: BorderRadius.circular(7),
              ),
              child: Padding(
                padding:
                    const EdgeInsets.only(left: 3, right: 3, top: 4, bottom: 3),
                child: Row(
                  children: [
                    Avatar(
                      user.userId,
                      r: 17,
                    ),
                    const SizedBox(
                      width: 5,
                    ),
                    Text(
                      user.name ?? "",
                      style: const TextStyle(fontSize: 16),
                    ),
                    const SizedBox(
                      width: 10,
                    )
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

Widget buildAnimalUi(Animal animal) {
  return GestureDetector(
    onTap: () {
      if (animal.id > 0) Get.to(() => AnimalProfilePage(animal: animal));
    },
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Container(
        decoration: BoxDecoration(
          // color: Colors.white,
          border: Border.all(color: Get.theme.colorScheme.onPrimaryContainer),
          borderRadius: BorderRadius.circular(5),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              fit: StackFit.passthrough,
              alignment: Alignment.center,
              children: [
                FileUi(
                  animal.avatarId,
                  defaultIcon: Icons.pets_outlined,
                ),
                if (animal.id == 0)
                  const Align(
                    alignment: Alignment.center,
                    child: Center(child: CircularProgressIndicator()),
                  )
              ],
            ),
            Padding(
              padding: const EdgeInsets.only(
                top: 10,
                left: 3,
              ),
              child: Text(
                animal.name,
                // style: const TextStyle(color: Colors.black, fontSize: 18),
              ),
            ),

            Padding(
              padding: const EdgeInsets.only(
                top: 10,
                left: 3,
              ),
              child: Text(
                "${getAnimalType(animal.type)}\n${animal.sex.name.toLowerCase()},${animal.breed}\n${dateMapper(animal.birthDay)}",
              ),
            ),
            if(animal.neutered)
              Padding(
                padding: const EdgeInsets.only(left: 3),
                child: Row(
                  children: [
                    Text("neutered".tr),
                    const Icon(Icons.check)
                  ],
                ),
              ),
          ],
        ),
      ),
    ),
  );
}

String getAnimalType(AnimalType type) {
  switch (type) {
    case AnimalType.CAT:
      return '🐱';
    case AnimalType.DOG:
      return '🐶';
    case AnimalType.HORSE:
      return '🐴';
    case AnimalType.RABBIT:
      return '🐇';
  }
}
