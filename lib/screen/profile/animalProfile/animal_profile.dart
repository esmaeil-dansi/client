import 'dart:math';
import 'package:dog_datting_client/db/Animal.dart';
import 'package:dog_datting_client/db/AnimalType.dart';
import 'package:dog_datting_client/db/Gallery.dart';
import 'package:dog_datting_client/repo/user_repo.dart';
import 'package:dog_datting_client/repo/animel_repo.dart';
import 'package:dog_datting_client/screen/circle_avatar.dart';
import 'package:dog_datting_client/screen/heath/dairy_page.dart';
import 'package:dog_datting_client/screen/heath/deworming_page.dart';
import 'package:dog_datting_client/screen/heath/disease_pattern_page.dart';
import 'package:dog_datting_client/screen/heath/food_page.dart';
import 'package:dog_datting_client/screen/heath/medication_page.dart';
import 'package:dog_datting_client/screen/heath/tick_protection_page.dart';
import 'package:dog_datting_client/screen/heath/vaccinations_page.dart';
import 'package:dog_datting_client/screen/heath/vet_visits_page.dart';
import 'package:dog_datting_client/screen/heath/weight_page.dart';
import 'package:dog_datting_client/screen/profile/gallery_page.dart';
import 'package:animate_gradient/animate_gradient.dart';
import 'package:dog_datting_client/screen/gallery_comment.dart';
import 'package:dog_datting_client/screen/profile/new_animal_first_page.dart';
import 'package:dog_datting_client/screen/shared/file_ui.dart';
import 'package:dog_datting_client/screen/shared/image_uI.dart';
import 'package:dog_datting_client/utils/selecImageButtomSheet.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:intl/intl.dart' as formatter;
import 'package:fluttertoast/fluttertoast.dart';
import 'package:lottie/lottie.dart';
import 'package:get/get.dart';

class AnimalProfilePage extends StatefulWidget {
  final Animal animal;

  const AnimalProfilePage({super.key, required this.animal});

  @override
  _AnimalProfilePageState createState() => _AnimalProfilePageState();
}

class _AnimalProfilePageState extends State<AnimalProfilePage>
    with TickerProviderStateMixin {
  final ScrollController _scrollController = ScrollController();
  var offset = 0.0.obs;

  final _animalRepo = GetIt.I.get<AnimalRepo>();
  final _userRepo = GetIt.I.get<UserRepo>();

  late Animation<double> _translateButton;

  final _isLost = false.obs;

  final _translateButtonValue = (56.0).obs;

  final _animal = Animal().obs;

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
    _animal.value = widget.animal;
    _isLost.value = widget.animal.lose;
    if (widget.animal.id > 0) {
      _animalRepo.fetchHeath(widget.animal.uid);
    }
    if (widget.animal.uid.isEmpty) {
      _animalRepo.save(widget.animal
        ..uid = widget.animal.owner +
            DateTime.now().millisecondsSinceEpoch.toString());
    }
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
                            label: Text("change_profile".tr),
                            onPressed: () {
                              _animate();
                              _currIndex.update((val) {
                                _currIndex.value = val == 0 ? 1 : 0;
                              });
                              // showSelectImage(setAvatar: true);
                            },
                            // backgroundColor: Colors.blue,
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
                              // showSelectImage(setAvatar: false);
                            },
                            // backgroundColor: Colors.blueAccent,
                            icon: const Icon(CupertinoIcons.photo)),
                      ),
                    ),
            ),
            FloatingActionButton(
                // backgroundColor: Colors.indigo,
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
              leading: IconButton(icon: const Icon(CupertinoIcons.back,color: Colors.black,), onPressed: () {
                Get.back();
              },),
              bottom: PreferredSize(
                preferredSize: const Size.fromHeight(0.0),
                child: Obx(() => offset > 240
                    ? const SizedBox()
                    : Container(
                        decoration: BoxDecoration(
                          color: Get.theme.colorScheme.background,
                          borderRadius: const BorderRadius.only(
                            topLeft: Radius.circular(30),
                            topRight: Radius.circular(30),
                          ),
                          // color: Colors.white,
                        ),
                        child: const Center(
                          child: SizedBox(
                            height: 25,
                          ),
                        ),
                      )),
              ),
              expandedHeight: 300.0,
              actions: [
                IconButton(
                    onPressed: () {
                      Get.to(() => NewAnimalFirstPage(
                          animal: widget.animal,
                          onEdit: (_) {
                            _animal.value = _;
                            setState(() {});
                          }));
                    },
                    icon: const Icon(
                      Icons.edit,
                      color: Colors.amber,
                    )),
                IconButton(
                    onPressed: () async {
                      if (await _userRepo.deleteAnimal(widget.animal)) {
                        Get.back();
                      }
                    },
                    icon: const Icon(
                      Icons.delete_outline,
                      color: Colors.redAccent,
                    )),
              ],
              backgroundColor: Get.theme.colorScheme.background,
              flexibleSpace: Obx(() => offset > 240
                  ? FlexibleSpaceBar(
                      title: Text(
                        getAnimalType(_animal.value.type) +
                            "\t" +
                            _animal.value.name,
                        textScaleFactor: 1,
                        style: Get.theme.textTheme.bodyLarge,
                      ),
                    )
                  : FlexibleSpaceBar(

                      key: const Key("1"),
                      titlePadding: offset > 240 ? null : EdgeInsets.zero,
                      expandedTitleScale: 1.2,
                      collapseMode: CollapseMode.pin,
                      title: AnimateGradient(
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
                            Obx(() => Positioned(
                                  bottom: -offset.value / 2,
                                  left: 0,
                                  right: 0,
                                  child: Center(
                                    child: Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: SizedBox(
                                          width: max(120 - offset.value, 150),
                                          height: max(125 - offset.value, 200),
                                          child: Avatar(
                                            _animal.value.avatarId,
                                            defaultIcon: Icons.pets_outlined,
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
              child: Obx(
            () => Container(
                color: Get.theme.colorScheme.background,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: <Widget>[
                    Container(
                      width: double.infinity,
                      decoration: const BoxDecoration(
                        // color: Colors.white,
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(20.0),
                          topRight: Radius.circular(20.0),
                        ),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.only(left: 10, right: 10),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(3.0),
                              child: Align(
                                alignment: Alignment.topLeft,
                                child: Text(
                                  getAnimalType(_animal.value.type) +
                                      "\t" +
                                      _animal.value.name,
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
                            InputDecorator(
                              decoration: InputDecoration(
                                labelText: 'Description'.tr,
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10.0),
                                ),
                              ),
                              child: Text(_animal.value.description),
                            ),
                            const SizedBox(
                              height: 10,
                            ),
                            InputDecorator(
                              decoration: InputDecoration(
                                labelText: 'Breed'.tr,
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10.0),
                                ),
                              ),
                              child: Text(_animal.value.breed),
                            ),
                            const SizedBox(
                              height: 10,
                            ),
                            InputDecorator(
                              decoration: InputDecoration(
                                labelText: 'Sex'.tr,
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10.0),
                                ),
                              ),
                              child: Text(_animal.value.sex.name.toLowerCase()),
                            ),
                            const SizedBox(
                              height: 10,
                            ),
                            InputDecorator(
                              decoration: InputDecoration(
                                labelText: 'Birthday'.tr,
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10.0),
                                ),
                              ),
                              child: Text(formatter.DateFormat('yyyy-MM-dd')
                                  .format(DateTime.fromMillisecondsSinceEpoch(
                                      _animal.value.birthDay))),
                            ),
                            const SizedBox(
                              height: 10,
                            ),
                            Container(
                              decoration: BoxDecoration(
                                color: Get.theme.focusColor,
                                border: Border.all(color: Get.theme.cardColor),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(_isLost.value
                                        ? "lost".tr
                                        : "declaring_the_animal_missing".tr),
                                    if (_isLost.isFalse)
                                      GestureDetector(
                                        onTap: () {
                                          Fluttertoast.showToast(
                                              msg: "animal_lost_toast".tr,
                                              toastLength: Toast.LENGTH_LONG,
                                              gravity: ToastGravity.CENTER,
                                              timeInSecForIosWeb: 1,
                                              backgroundColor: Colors.green,
                                              textColor: Colors.white,
                                              fontSize: 18.0);
                                          _isLost.value = !_isLost.value;
                                          _animal.value.lose = _isLost.value;
                                          _userRepo.editAnimal(_animal.value,false);
                                        },
                                        child: Container(
                                          width: 45,
                                          height: 45,
                                          decoration: BoxDecoration(
                                              color: Colors.cyan,
                                              borderRadius:
                                                  BorderRadius.circular(50)),
                                          child: const Padding(
                                            padding: EdgeInsets.all(6.0),
                                            child: Icon(
                                              CupertinoIcons.speaker_3_fill,
                                              color: Colors.red,
                                              size: 23,
                                            ),
                                          ),
                                        ),
                                      )
                                    else
                                      Switch(
                                          value: _isLost.value,
                                          onChanged: (_) {
                                            _isLost.value = !_isLost.value;
                                            _animal.value.lose = _isLost.value;
                                            _userRepo.editAnimal(_animal.value,false);
                                          })
                                  ],
                                ),
                              ),
                            )
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: StreamBuilder<List<Gallery>?>(
                          stream: _userRepo.watchGallery(_animal.value.uid),
                          builder: (context, snapshot) {
                            return _buildSection(
                                title: "Gallery".tr,
                                buttonText: "Add_a_photo".tr,
                                body: snapshot.hasData &&
                                        snapshot.data != null &&
                                        snapshot.data!.isNotEmpty
                                    ? LimitedBox(
                                        maxHeight: 200,
                                        child: ListView.builder(
                                            scrollDirection: Axis.horizontal,
                                            itemCount: snapshot.data!.length,
                                            itemBuilder: (c, index) {
                                              return _buildGalleryUi(
                                                  snapshot.data![index]);
                                            }),
                                      )
                                    : Container(
                                        height: 60,
                                        width: double.infinity,
                                        decoration: BoxDecoration(
                                          color: Get.theme.highlightColor,
                                          border: Border.all(
                                              color: Get.theme.cardColor),
                                          borderRadius:
                                              BorderRadius.circular(10),
                                        ),
                                        child: Center(
                                            child: Text(
                                          "gallery_is_empty".tr,
                                        )),
                                      ),
                                iconData: Icons.camera_alt,
                                onTap: () {
                                  showSelectImage();
                                });
                          }),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: InputDecorator(
                        decoration: InputDecoration(
                            labelText:
                                'heath_records'.tr + '\t ${_animal.value.name}',
                            labelStyle: TextStyle(fontSize: 20)),
                        child: Padding(
                          padding: const EdgeInsets.only(top: 12),
                          child: GridView.count(
                              physics: const NeverScrollableScrollPhysics(),
                              shrinkWrap: true,
                              // Create a grid with 2 columns. If you change the scrollDirection to
                              // horizontal, this produces 2 rows.
                              crossAxisCount: 2,
                              // Generate 100 widgets that display their index in the List.
                              children: [
                                _buildHeathItem("Vaccinations".tr,
                                    VaccinationsPage(widget.animal)),
                                _buildHeathItem("Medication".tr,
                                    MedicationPage(widget.animal)),
                                _buildHeathItem(
                                    "Weight".tr, WeightPage(widget.animal)),
                                _buildHeathItem(
                                    "Food".tr, FoodPage(widget.animal)),
                                _buildHeathItem("Disease_patterns".tr,
                                    DiseasePatternPage(widget.animal)),
                                _buildHeathItem("Vet_Visit".tr,
                                    VetVisitsPage(widget.animal)),
                                _buildHeathItem("Deworming".tr,
                                    DewormingPage(widget.animal)),
                                _buildHeathItem("Tick_protection".tr,
                                    TickProtectionPage(widget.animal)),
                                _buildHeathItem(
                                    "Diary".tr, DairyPage(widget.animal)),
                              ]),
                        ),
                      ),
                    ),
                  ],
                )),
          )),
        ],
      ),
    );
  }

  void showSelectImage({bool setAvatar = false}) {
    showSelectImageBottomSheet((path) {
      Get.to(() => GalleryComment(
            filePath: path.first,
            owner: widget.animal.uid,
          ));
    });
  }

  Widget _buildHeathItem(
    String name,
    Widget page,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      child: Container(
        // width: 10,
        height: 30,
        decoration: BoxDecoration(
          // color: Colors.white,
          border: Border.all(color: Colors.black),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              name,
              style: const TextStyle(fontSize: 15),
            ),
            Center(
              child: Lottie.asset(
                  'assets/${name.trim().toLowerCase().replaceAll(" ", "")}.json',
                  width: 70,
                  height: 70,
                  repeat: true),
            ),
            ElevatedButton(
                style: ElevatedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    // backgroundColor: Colors.white,
                    side: const BorderSide(color: Colors.black)),
                onPressed: () {
                  Get.to(() => page);
                },
                child: const Icon(
                  Icons.add,
                  color: Colors.green,
                ))
          ],
        ),
      ),
    );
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
        // mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(title),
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
                            fontSize: 18, fontWeight: FontWeight.normal),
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
                    defaultIcon:
                        const IconData(0xe4a1, fontFamily: 'MaterialIcons'),
                    isClickAble: true,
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

  String getB(int d) {
    var y = d / 365;
    var m = y.floor();

    return "${y.round()}\t year.tr $m\t month";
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
}
