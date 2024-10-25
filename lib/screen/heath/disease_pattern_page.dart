import 'dart:io';

import 'package:dog_datting_client/db/Animal.dart';
import 'package:dog_datting_client/db/heath/DiseasePattern.dart';
import 'package:dog_datting_client/repo/animel_repo.dart';
import 'package:dog_datting_client/screen/heath/addHeath/add_disease_pattern_page.dart';
import 'package:dog_datting_client/screen/heath/delete_widget.dart';
import 'package:dog_datting_client/screen/heath/heath_image_view.dart';
import 'package:dog_datting_client/screen/shared/image_uI.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_it/get_it.dart';
import 'package:intl/intl.dart';
import 'package:lottie/lottie.dart';

class DiseasePatternPage extends StatelessWidget {
  final Animal animal;

  DiseasePatternPage(this.animal, {super.key});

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
              stream: _animalRepo.watchDiseasePattern(animal.uid),
              builder: (c, s) {
                if (s.hasData && s.data != null && s.data!.isNotEmpty) {
                  return Column(
                    children: [
                      const SizedBox(
                        height: 40,
                      ),
                      Center(
                        child: Lottie.asset('assets/diseasepatterns.json',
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
                      child: Lottie.asset('assets/diseasepatterns.json',
                          width: 170, height: 170, repeat: true),
                    ),
                    const SizedBox(
                      height: 15,
                    ),
                    Text("not have a disease patterns".tr),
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
                    'Add_disease_pattern'.tr,
                    style: const TextStyle(fontSize: 20),
                  ),
                  onPressed: () {
                    Get.to(AddDiseasePatternPage(animal));
                  },
                )),
          ),
        ],
      ),
    );
  }

  Widget _buildFoodAtIndex(DiseasePattern d) {
    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTap: () {
        Get.bottomSheet(HeathImageView(d.fileUuids ?? [], d.note));
      },
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Container(
          decoration: BoxDecoration(
            color: Get.theme.highlightColor,
            border: Border.all(color: Colors.black),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  deleteHeath(() {
                    _animalRepo.deleteDiseasePattern(d);
                  }),
                  const Icon(
                    Icons.remove_red_eye,
                    size: 30,
                  ),
                  Text(d.symptoms.first),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Icon(Icons.date_range),
                          const SizedBox(width: 20,),
                          Column(
                            children: [
                              Text(DateFormat('MM/dd/yyyy').format(
                                  DateTime.fromMillisecondsSinceEpoch(d.initTime))),
                              Text(DateFormat('MM/dd/yyyy').format(
                                  DateTime.fromMillisecondsSinceEpoch(d.endTime))),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
