import 'dart:math';

import 'package:dog_datting_client/db/Animal.dart';
import 'package:dog_datting_client/repo/account_repo.dart';
import 'package:dog_datting_client/repo/user_repo.dart';
import 'package:dog_datting_client/screen/shared/file_ui.dart';
import 'package:dog_datting_client/screen/shared/image_uI.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:get/get.dart';
import 'package:animate_gradient/animate_gradient.dart';
import 'package:intl/intl.dart';


class AnimalPage extends StatefulWidget {
  Animal animal;

  AnimalPage({required this.animal, super.key});

  @override
  State<AnimalPage> createState() => _AnimalPageState();
}

class _AnimalPageState extends State<AnimalPage> {
  var offset = 0.0.obs;

  final _accountRepo = GetIt.I.get<AccountRepo>();
  final _userRepo = GetIt.I.get<UserRepo>();

  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    _scrollController.addListener(() {
      offset.update((val) {
        offset.value = _scrollController.offset;
      });
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        controller: _scrollController,
        slivers: <Widget>[
          SliverAppBar(
              actions: widget.animal.owner == _accountRepo.currentUserId
                  ? [
                      TextButton(
                        onPressed: () async {
                          var res = await _userRepo.deleteAnimal(widget.animal);
                          if (res) {
                            Get.back();
                          } else {
                            // Get.bottomSheet();
                          }
                        },
                        child: Icon(
                          CupertinoIcons.delete,
                          color: Colors.black,
                        ),
                      )
                    ]
                  : null,
              // leading: controller.offset > 240 ? IconButton(onPressed: (){}, icon: Icon(Icons.arrow_back_ios)) : const SizedBox.shrink(),
              pinned: true,
              leading: IconButton(icon: Icon(Icons.arrow_back,color: Colors.black,),onPressed: (){Get.back();},),
              expandedHeight: 400.0,
              backgroundColor: Colors.white,
              flexibleSpace: FlexibleSpaceBar(
                key: const Key("1"),
                 titlePadding:  EdgeInsets.zero,
                expandedTitleScale: 2,
                collapseMode: CollapseMode.pin,
                title: AnimateGradient(
                  primaryColors: [
                    Colors.white,
                    Colors.white,
                    // Colors.green.shade100,
                    // Colors.white,
                  ],
                  secondaryColors: const [
                    Colors.white,
                    Colors.white,
                  ],
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: FileUi(
                      widget.animal.avatarId,
                      defaultIcon: Icons.pets_outlined,
                    ),
                  ),
                ),
                centerTitle: true,
              )),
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
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(3.0),
                              child: Align(
                                alignment: Alignment.topLeft,
                                child: Text(
                                  widget.animal.name,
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
                              child: Text(widget.animal.description),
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
                              child: Text(widget.animal.breed),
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
                              child: Text(widget.animal.sex.name.toLowerCase()),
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
                              child: Text(DateFormat('yyyy-MM-dd').format(
                                  DateTime.fromMillisecondsSinceEpoch(
                                      widget.animal.birthDay))),
                            ),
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
}
