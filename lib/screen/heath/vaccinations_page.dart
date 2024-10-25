import 'package:dog_datting_client/db/Animal.dart';
import 'package:dog_datting_client/db/heath/Vaccinations.dart';
import 'package:dog_datting_client/repo/animel_repo.dart';
import 'package:dog_datting_client/screen/heath/addHeath/add_vaccinations_page.dart';
import 'package:dog_datting_client/screen/heath/delete_widget.dart';
import 'package:dog_datting_client/screen/heath/heath_image_view.dart';
import 'package:dog_datting_client/utils/normal_submit_button.dart';
import 'package:flutter/material.dart';

import 'package:get_it/get_it.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:intl/intl.dart';

class VaccinationsPage extends StatelessWidget {
  final Animal animal;

  VaccinationsPage(this.animal, {super.key});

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
              stream: _animalRepo.watchVaccinations(animal.uid),
              builder: (c, s) {
                if (s.hasData && s.data != null && s.data!.isNotEmpty) {
                  return Column(
                    children: [
                      const SizedBox(
                        height: 40,
                      ),
                      Center(
                        child: Lottie.asset('assets/vaccinations.json',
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
                      child: Lottie.asset('assets/vaccinations.json',
                          width: 170, height: 170, repeat: true),
                    ),
                    const SizedBox(
                      height: 15,
                    ),
                    Text("not_have_a_vaccinations".tr),
                  ],
                );
              }),
          normalSubmitButton(
              "Add_vaccinations", () => Get.to(AddVaccinationsPage(animal))),
        ],
      ),
    );
  }

  Widget _buildItemAtIndex(Vaccinations vaccinations) {
    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTap: () {
        Get.bottomSheet(
          HeathImageView(
            vaccinations.fileUuids ?? [],
            vaccinations.note,
          ),
        );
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
                  const Icon(
                    Icons.remove_red_eye,
                    size: 25,
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: SizedBox(
                      width: MediaQuery
                          .of(Get.context!)
                          .size
                          .width * (1 / 4),
                      child: Text(
                        vaccinations.vaccine,
                        overflow: TextOverflow.clip,
                      ),
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(DateFormat('MM/dd/yyyy').format(
                          DateTime.fromMillisecondsSinceEpoch(
                              vaccinations.initTime))),
                      Text(DateFormat('MM/dd/yyyy,').format(
                          DateTime.fromMillisecondsSinceEpoch(
                              vaccinations.endTime))),
                    ],
                  ),
                  deleteHeath(() {
                    _animalRepo.deleteVaccinations(vaccinations);
                  }),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
