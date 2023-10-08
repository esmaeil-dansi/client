import 'dart:io';

import 'package:dog_datting_client/db/Animal.dart';
import 'package:dog_datting_client/db/heath/VetVisits.dart';
import 'package:dog_datting_client/repo/animelRepo.dart';
import 'package:dog_datting_client/screen/heath/addHeath/AddVetVisitsPage.dart';
import 'package:dog_datting_client/screen/shared/ImageUI.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:intl/intl.dart';

class VetVisitsPage extends StatelessWidget {
  final Animal animal;

  VetVisitsPage(this.animal, {super.key});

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
              stream: _animalRepo.watchVetVisits(animal.uid),
              builder: (c, s) {
                if (s.hasData && s.data != null && s.data!.isNotEmpty) {
                  return Column(
                    children: [
                      const SizedBox(
                        height: 40,
                      ),
                      Center(
                        child: Lottie.asset('assets/vetvisite.json',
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
                      child: Lottie.asset('assets/vetvisite.json',
                          width: 170, height: 170, repeat: true),
                    ),
                    const SizedBox(
                      height: 15,
                    ),
                    const Text("not have a vetvisite !"),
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
                    "Add vet visite",
                    style: TextStyle(fontSize: 20),
                  ),
                  onPressed: () {
                    Get.to(AddVetVisitsPage(animal));
                  },
                )),
          ),
        ],
      ),
    );
  }

  Widget _buildItemAtIndex(VetVisits v) {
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
                v.reason,
                style: const TextStyle(fontSize: 20),
              ),
              Text(v.note),
              Expanded(
                child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    shrinkWrap: true,
                    itemCount: v.fileUuids?.length ?? 0,
                    itemBuilder: (c, i) {
                      return SizedBox(
                        height: 10,
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: ClipRRect(
                              borderRadius: BorderRadius.circular(4.0),
                              child: ImageUi(
                                fileUid: v.fileUuids![i],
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
                      .format(DateTime.fromMillisecondsSinceEpoch(v.time))),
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
                    Icons.note,
                    color: Colors.blue,
                    size: 30,
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        v.reason,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      Row(
                        children: [
                          const Icon(Icons.date_range),
                          Text(DateFormat('MM/dd/yyyy, hh:mm a').format(
                              DateTime.fromMillisecondsSinceEpoch(v.time))),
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
