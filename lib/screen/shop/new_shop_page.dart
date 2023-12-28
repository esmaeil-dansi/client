import 'dart:io';

import 'package:dog_datting_client/db/Shop.dart';
import 'package:dog_datting_client/repo/account_repo.dart';
import 'package:dog_datting_client/repo/shop_repo.dart';
import 'package:dog_datting_client/utils/selecImageButtomSheet.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:get_it/get_it.dart';
import 'package:rxdart/rxdart.dart';
import 'package:get/get.dart' as getx;

class NewShopPage extends StatefulWidget {
  const NewShopPage({super.key});

  @override
  State<NewShopPage> createState() => _NewShopPageState();
}

class _NewShopPageState extends State<NewShopPage> {
  final BehaviorSubject<bool> _startUploadPost = BehaviorSubject.seeded(false);
  final _accountRepo = GetIt.I.get<AccountRepo>();
  final _shopRepo = GetIt.I.get<ShopRepo>();
  final _path = "".obs;

  final _descriptionTextController = TextEditingController();
  final _nameTextController = TextEditingController();
  final _linkTextController = TextEditingController();
  final _itemsFilePaths = <String>[].obs;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text("new_shop".tr),
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    controller: _nameTextController,
                    minLines: 1,
                    decoration: InputDecoration(
                      labelText: "name".tr,
                      border: OutlineInputBorder(
                        borderSide:
                            const BorderSide(width: 3, color: Colors.red),
                        //<-- SEE HERE
                        borderRadius: BorderRadius.circular(5.0),
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  TextField(
                    maxLines: 4,
                    minLines: 2,
                    controller: _descriptionTextController,
                    maxLength: 500,
                    decoration: InputDecoration(
                      labelText: "description".tr,
                      border: OutlineInputBorder(
                        borderSide:
                            const BorderSide(width: 3, color: Colors.red),
                        //<-- SEE HERE
                        borderRadius: BorderRadius.circular(5.0),
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  TextField(
                    maxLines: 2,
                    minLines: 1,
                    controller: _linkTextController,
                    decoration: InputDecoration(
                      labelText: "link".tr,
                      border: OutlineInputBorder(
                        borderSide:
                            const BorderSide(width: 3, color: Colors.red),
                        //<-- SEE HERE
                        borderRadius: BorderRadius.circular(5.0),
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  const Divider(),
                  InputDecorator(
                    decoration: InputDecoration(
                      labelText: 'Image'.tr,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10.0),
                      ),
                    ),
                    child: Obx(() => _path.value.isNotEmpty
                        ? Stack(
                            // alignment: Alignment.center,
                            fit: StackFit.passthrough,
                            children: [
                              LimitedBox(
                                maxHeight: 200,
                                child: ClipRRect(
                                    borderRadius: BorderRadius.circular(10),
                                    child: Image(
                                      image:
                                          Image.file(File(_path.value)).image,
                                      fit: BoxFit.fill,
                                    )),
                              ),
                              Positioned(
                                right: 10,
                                bottom: 10,
                                child: IconButton(
                                  onPressed: () {
                                    showSelectImageBottomSheet((path) => {
                                          _path.update((val) {
                                            _path.value = path.first;
                                          })
                                        });
                                  },
                                  icon: const Icon(
                                    Icons.change_circle_outlined,
                                    color: Colors.yellowAccent,
                                    size: 28,
                                  ),
                                ),
                              )
                            ],
                          )
                        : IconButton(
                            onPressed: () {
                              FocusScope.of(context).unfocus();
                              showSelectImageBottomSheet((path) => {
                                    _path.update((val) {
                                      _path.value = path.first;
                                    })
                                  });
                            },
                            icon: const Icon(Icons.add_a_photo))),
                  ),
                  const Divider(),
                  SizedBox(
                    height: 140,
                    child: Row(
                      children: [
                        Container(
                          width: 80,
                          height: 80,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(50),
                              color: Colors.black12),
                          child: IconButton(
                              onPressed: () {
                                showSelectImageBottomSheet(
                                  (_) {
                                    _itemsFilePaths.addAll(_);
                                  },
                                  multi: true,
                                );
                              },
                              icon: const Center(
                                child: Icon(
                                  Icons.add_a_photo_outlined,
                                  size: 25,
                                ),
                              )),
                        ),
                        const SizedBox(
                          width: 20,
                        ),
                        Obx(
                          () => _itemsFilePaths.isNotEmpty
                              ? Expanded(
                                  child: ListView.builder(
                                      itemCount: _itemsFilePaths.length,
                                      scrollDirection: Axis.horizontal,
                                      itemBuilder: (c, index) {
                                        return Stack(
                                          children: [
                                            Padding(
                                              padding: const EdgeInsets.all(5),
                                              child: GestureDetector(
                                                child: ClipRRect(
                                                  borderRadius:
                                                      BorderRadius.circular(4.0),
                                                  child: Image(
                                                    image: Image.file(File(
                                                            _itemsFilePaths[
                                                                index]))
                                                        .image,
                                                    fit: BoxFit.cover,
                                                  ),
                                                ),
                                                onTap: () {
                                                  Get.to(() => Scaffold(
                                                        appBar: AppBar(),
                                                        body: Padding(
                                                          padding:
                                                              const EdgeInsets
                                                                  .all(8.0),
                                                          child: Image(
                                                            image: Image.file(File(
                                                                    _itemsFilePaths[
                                                                        index]))
                                                                .image,
                                                            fit: BoxFit.fill,
                                                          ),
                                                        ),
                                                      ));
                                                },
                                              ),
                                            ),
                                            Align(
                                              alignment: Alignment.topLeft,
                                              child: Container(
                                                width: 30,
                                                height: 30,
                                                decoration: BoxDecoration(
                                                    color: Colors.white60,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            50)),
                                                child: IconButton(
                                                  icon: const Icon(
                                                    CupertinoIcons.clear,
                                                    size: 16,
                                                    color: Colors.redAccent,
                                                  ),
                                                  onPressed: () {
                                                    _itemsFilePaths
                                                        .removeAt(index);
                                                  },
                                                ),
                                              ),
                                            ),
                                          ],
                                        );
                                      }),
                                )
                              : SizedBox(
                                  height: MediaQuery.of(context).size.height / 2,
                                  child: Center(
                                      child:
                                          Text("Photos_of_products".tr)),
                                ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 30,)
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Align(
              alignment: Alignment.bottomCenter,
              child: SizedBox(
                width: double.infinity,
                height: 40,
                child: ElevatedButton(
                    style:
                        ElevatedButton.styleFrom(backgroundColor: Colors.green),
                    onPressed: () async {
                      _startUploadPost.add(true);
                      bool result = await _shopRepo.createShop(Shop(
                          ownerId: _accountRepo.currentUserId,
                          avatar: _path.value,
                          itemPath: _itemsFilePaths,
                          link: _linkTextController.text,
                          shopId: _accountRepo.currentUserId,
                          title: _nameTextController.text,
                          description: _descriptionTextController.text));

                      _startUploadPost.add(false);
                      if (result) {
                        Fluttertoast.showToast(
                            msg: "after_approved".tr,
                            toastLength: Toast.LENGTH_SHORT,
                            gravity: ToastGravity.CENTER,
                            timeInSecForIosWeb: 1,
                            backgroundColor: Colors.blueAccent,
                            textColor: Colors.white,
                            fontSize: 16.0);
                        Get.back();
                      } else {
                        Fluttertoast.showToast(
                            msg: "error_try_again".tr,
                            toastLength: Toast.LENGTH_SHORT,
                            gravity: ToastGravity.CENTER,
                            timeInSecForIosWeb: 1,
                            backgroundColor: Colors.blueAccent,
                            textColor: Colors.red,
                            fontSize: 16.0);
                      }
                    },
                    child: StreamBuilder<bool>(
                        stream: _startUploadPost,
                        builder: (context, snapshot) {
                          if (snapshot.hasData &&
                              snapshot.data != null &&
                              snapshot.data!) {
                            return const SizedBox(
                              height: 30,
                              child: Center(
                                child: CircularProgressIndicator(),
                              ),
                            );
                          }
                          return Text(
                            "Submit".tr,
                            style: const TextStyle(fontSize: 18),
                          );
                        })),
              ),
            ),
          )
        ],
      ),
    );
  }
}
