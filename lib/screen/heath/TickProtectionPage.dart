import 'dart:io';

import 'package:dog_datting_client/db/Animal.dart';
import 'package:dog_datting_client/db/heath/TickProtection.dart';
import 'package:dog_datting_client/repo/animelRepo.dart';
import 'package:dog_datting_client/screen/heath/addHeath/AddTickProtectionPage.dart';
import 'package:dog_datting_client/screen/shared/ImageUI.dart';
import 'package:flutter/material.dart';

import 'package:get_it/get_it.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:intl/intl.dart';

class TickProtectionPage extends StatelessWidget {
  final Animal animal;

  TickProtectionPage(this.animal);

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
              stream: _animalRepo.watchTickProtection(animal.uid),
              builder: (c, s) {
                if (s.hasData && s.data != null && s.data!.isNotEmpty) {
                  return Column(
                    children: [
                      SizedBox(
                        height: 40,
                      ),
                      Center(
                        child: Lottie.asset('assets/tickprotection.json',
                            width: 100, height: 100, repeat: true),
                      ),
                      ListView.builder(
                          shrinkWrap: true,
                          itemCount: s.data!.length,
                          itemBuilder: (c, i) {
                            return _buildFoodAtIndex(s.data![i]);
                          }),
                    ],
                  );
                }
                return Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Center(
                      child: Lottie.asset('assets/tickprotection.json',
                          width: 170, height: 170, repeat: true),
                    ),
                    const SizedBox(
                      height: 15,
                    ),
                    const Text("not have a tickprotection !"),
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
                  child: const Text(
                    "Add tick protection",
                    style: TextStyle(fontSize: 20),
                  ),
                  onPressed: () {
                    Get.to(AddTickProtectionPage(animal));
                  },
                )),
          ),
        ],
      ),
    );
  }

  Widget _buildFoodAtIndex(TickProtection t) {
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
                t.preparation,
                style: const TextStyle(fontSize: 20),
              ),
              Text(t.note),
              Expanded(
                child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    shrinkWrap: true,
                    itemCount: t.fileUuids?.length ?? 0,
                    itemBuilder: (c, i) {
                      return SizedBox(
                        height: 10,
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: ClipRRect(
                              borderRadius: BorderRadius.circular(4.0),
                              child: ImageUi(
                                fileUid: t.fileUuids![i],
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
                  Text(DateFormat('MM/dd/yyyy, hh:mm a')
                      .format(DateTime.fromMillisecondsSinceEpoch(t.initTime))),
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
                      // Text(
                      //   food.type.name.replaceAll("_", " "),
                      //   style: const TextStyle(fontWeight: FontWeight.bold),
                      // ),
                      Row(
                        children: [
                          const Icon(Icons.date_range),
                          Text(DateFormat('MM/dd/yyyy, hh:mm a').format(
                              DateTime.fromMillisecondsSinceEpoch(t.initTime))),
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
