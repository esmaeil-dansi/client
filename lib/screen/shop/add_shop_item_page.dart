import 'dart:io';

import 'package:dog_datting_client/db/Shop.dart';
import 'package:dog_datting_client/db/ShopItem.dart';
import 'package:dog_datting_client/repo/shop_repo.dart';
import 'package:dog_datting_client/utils/selecImageButtomSheet.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:get_it/get_it.dart';

class AddShopItemPage extends StatefulWidget {
  final Shop shop;

  const AddShopItemPage({super.key, required this.shop});

  @override
  State<AddShopItemPage> createState() => _AddShopItemPageState();
}

class _AddShopItemPageState extends State<AddShopItemPage> {
  final _selectedFilePaths = <String>[].obs;


  final _startUploadPost = false.obs;

  final _shopRepo = GetIt.I.get<ShopRepo>();

  final _descriptionTextController = TextEditingController();

  final _amountTextController = TextEditingController();

  final _nameTextController = TextEditingController();

  @override
  void initState() {

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(widget.shop.title),
      ),
      body: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 20, left: 10, right: 10),
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Column(
                    children: [
                      const SizedBox(
                        height: 10,
                      ),
                      TextField(
                        controller: _nameTextController,
                        maxLength: 100,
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
                        minLines: 1,
                        controller: _descriptionTextController,
                        maxLength: 200,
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
                        keyboardType: TextInputType.number,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly
                        ],
                        controller: _amountTextController,
                        decoration: InputDecoration(
                          labelText: "amount".tr,
                          border: OutlineInputBorder(
                            borderSide:
                                const BorderSide(width: 3, color: Colors.red),
                            //<-- SEE HERE
                            borderRadius: BorderRadius.circular(5.0),
                          ),
                        ),
                      ),
                    ],
                  ),
                  Align(
                    alignment: Alignment.bottomCenter,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        const Divider(),
                        SizedBox(
                          height: 120,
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
                                          _handelAttachImage(_);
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
                              StreamBuilder(
                                stream: _selectedFilePaths.stream,
                                builder: (c, s) {
                                  return Container(
                                    child: s.hasData &&
                                            s.data != null &&
                                            s.data!.isNotEmpty
                                        ? Expanded(
                                            child: ListView.builder(
                                                itemCount: s.data?.length,
                                                scrollDirection:
                                                    Axis.horizontal,
                                                itemBuilder: (c, index) {
                                                  return Stack(
                                                    children: [
                                                      Padding(
                                                        padding:
                                                            const EdgeInsets
                                                                .all(5),
                                                        child: GestureDetector(
                                                          child: ClipRRect(
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        4.0),
                                                            child: Image(
                                                              image: Image.file(
                                                                      File(s.data![
                                                                          index]))
                                                                  .image,
                                                              fit: BoxFit.cover,
                                                            ),
                                                          ),
                                                          onTap: () {
                                                            Get.to(
                                                                () => Scaffold(
                                                                      appBar:
                                                                          AppBar(),
                                                                      body:
                                                                          Padding(
                                                                        padding: const EdgeInsets
                                                                            .all(
                                                                            8.0),
                                                                        child:
                                                                            Image(
                                                                          image:
                                                                              Image.file(File(s.data![index])).image,
                                                                          fit: BoxFit
                                                                              .fill,
                                                                        ),
                                                                      ),
                                                                    ));
                                                          },
                                                        ),
                                                      ),
                                                      Align(
                                                        alignment:
                                                            Alignment.topLeft,
                                                        child: Container(
                                                          width: 20,
                                                          height: 20,
                                                          decoration: BoxDecoration(
                                                              color: Colors
                                                                  .white60,
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          50)),
                                                          child: IconButton(
                                                            icon: const Icon(
                                                              CupertinoIcons
                                                                  .clear,
                                                              size: 16,
                                                              color: Colors
                                                                  .redAccent,
                                                            ),
                                                            onPressed: () {
                                                              _selectedFilePaths
                                                                  .removeAt(
                                                                      index);
                                                            },
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  );
                                                }),
                                          )
                                        : SizedBox(
                                            height: MediaQuery.of(context)
                                                    .size
                                                    .height /
                                                2,
                                            child: Center(
                                                child: Text(
                                                    "not_have_image_to_your_post"
                                                        .tr)),
                                          ),
                                  );
                                },
                              ),
                            ],
                          ),
                        ),
                        const Divider(),
                      ],
                    ),
                  )
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(4.0),
            child: Align(
              alignment: Alignment.bottomCenter,
              child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                      minimumSize: Size(MediaQuery.of(context).size.width, 55),
                      backgroundColor: Colors.green),
                  onPressed: () async {
                    _startUploadPost.update((val) {
                      val = true;
                    });
                    ShopItem shopItem = ShopItem(
                      shopId: widget.shop.shopId,
                      name: _nameTextController.text,
                      details: _descriptionTextController.text,
                      filesUuid: _selectedFilePaths,
                      price: double.parse(_amountTextController.text),
                    );
                    var res = await _shopRepo.uploadNewShopItem(shopItem);
                    _startUploadPost.update((val) {
                      val = false;
                    });
                    if (res) {
                      Fluttertoast.showToast(
                          msg: "successful",
                          toastLength: Toast.LENGTH_SHORT,
                          gravity: ToastGravity.CENTER,
                          timeInSecForIosWeb: 1,
                          backgroundColor: Colors.blueAccent,
                          textColor: Colors.white,
                          fontSize: 16.0);
                      Get.back();
                    } else {
                      Fluttertoast.showToast(
                          msg: "error ! please try later",
                          toastLength: Toast.LENGTH_SHORT,
                          gravity: ToastGravity.CENTER,
                          timeInSecForIosWeb: 1,
                          backgroundColor: Colors.blueAccent,
                          textColor: Colors.red,
                          fontSize: 16.0);
                    }
                  },
                  child: Obx(() => _startUploadPost.value
                      ? const SizedBox(
                          height: 30,
                          child: Center(
                            child: CircularProgressIndicator(),
                          ),
                        )
                      : Text(
                          "Add".tr,
                          style: const TextStyle(fontSize: 18),
                        ))),
            ),
          )
        ],
      ),
    );
  }

  void _handelAttachImage(List<String> paths) {
    _selectedFilePaths.addAll(paths);
  }
}
