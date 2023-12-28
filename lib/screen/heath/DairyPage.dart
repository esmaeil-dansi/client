import 'dart:io';

import 'package:dog_datting_client/db/Animal.dart';
import 'package:dog_datting_client/db/heath/Diary.dart';
import 'package:dog_datting_client/repo/animel_repo.dart';
import 'package:dog_datting_client/screen/heath/addHeath/AddDairyPage.dart';
import 'package:dog_datting_client/screen/shared/image_uI.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:lottie/lottie.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class DairyPage extends StatelessWidget {
  final Animal animal;

  DairyPage(this.animal, {super.key});

  final _animalRepo = GetIt.I.get<AnimalRepo>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(animal.name),
      ),
      body: Stack(
        children: [
          StreamBuilder(
              stream: _animalRepo.watchDairy(animal.uid),
              builder: (c, s) {
                if (s.hasData && s.data != null && s.data!.isNotEmpty) {
                  return Column(
                    children: [
                      const SizedBox(
                        height: 40,
                      ),
                      Center(
                        child: Lottie.asset('assets/diary.json',
                            width: 100, height: 100, repeat: true),
                      ),
                      ListView.builder(
                          shrinkWrap: true,
                          itemCount: s.data!.length,
                          itemBuilder: (c, i) {
                            return _buildItemAtIndex(s.data![i]);
                          }),
                    ],
                  );
                }
                return Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Center(
                      child: Lottie.asset('assets/diary.json',
                          width: 170, height: 170, repeat: true),
                    ),
                    const SizedBox(
                      height: 15,
                    ),
                    Text("not_have_a_diary".tr),
                  ],
                );
              }),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Align(
                alignment: Alignment.bottomCenter,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                      minimumSize: Size(MediaQuery.of(context).size.width, 55),
                      backgroundColor: Colors.green),
                  child: Text(
                    "Add_diary".tr,
                    style: TextStyle(fontSize: 20),
                  ),
                  onPressed: () {
                    Get.to(AddDairyPage(animal));
                  },
                )),
          ),
        ],
      ),
    );
  }

  Widget _buildItemAtIndex(Diary dairy) {
    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTap: () {
        Get.bottomSheet(Container(
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(color: Colors.black),
            borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(15), topRight: Radius.circular(15)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                dairy.title,
                style: const TextStyle(fontSize: 20),
              ),
              Text(dairy.note),
              Expanded(
                child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    shrinkWrap: true,
                    itemCount: dairy.fileUuids?.length ?? 0,
                    itemBuilder: (c, i) {
                      return SizedBox(
                        height: 10,
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: ClipRRect(
                              borderRadius: BorderRadius.circular(4.0),
                              child: ImageUi(
                                fileUid: dairy.fileUuids![i],
                              )),
                        ),
                      );
                    }),
              ),
              const SizedBox(
                height: 20,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.date_range),
                  Text(DateFormat('MM/dd/yyyy, hh:mm a').format(
                      DateTime.fromMillisecondsSinceEpoch(dairy.initTime))),
                ],
              ),
            ],
          ),
        ));
      },
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(color: Colors.black),
            borderRadius: BorderRadius.circular(5),
          ),
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Icon(
                    Icons.note_alt_outlined,
                    color: Colors.blue,
                    size: 30,
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        dairy.title,
                        style: const TextStyle(fontSize: 18),
                      ),
                      Row(
                        children: [
                          const Icon(Icons.date_range),
                          Text(DateFormat('MM/dd/yyyy, hh:mm a').format(
                              DateTime.fromMillisecondsSinceEpoch(
                                  dairy.initTime))),
                        ],
                      ),
                    ],
                  ),
                  const Icon(Icons.arrow_forward_ios)
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
