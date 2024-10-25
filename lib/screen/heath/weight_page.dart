import 'package:dog_datting_client/db/Animal.dart';
import 'package:dog_datting_client/db/heath/Weight.dart';
import 'package:dog_datting_client/repo/animel_repo.dart';
import 'package:dog_datting_client/screen/heath/addHeath/add_weight_page.dart';
import 'package:dog_datting_client/screen/heath/delete_widget.dart';
import 'package:dog_datting_client/screen/heath/heath_image_view.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:intl/intl.dart';

class WeightPage extends StatelessWidget {
  final Animal animal;

  WeightPage(this.animal, {super.key});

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
              stream: _animalRepo.watchWeight(animal.uid),
              builder: (c, s) {
                if (s.hasData && s.data != null && s.data!.isNotEmpty) {
                  return Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const SizedBox(
                        height: 40,
                      ),
                      Center(
                        child: Lottie.asset('assets/weight.json',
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
                      child: Lottie.asset('assets/weight.json',
                          width: 170, height: 170, repeat: true),
                    ),
                    const SizedBox(
                      height: 15,
                    ),
                    Text("not_have_a_weight".tr),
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
                    "Add_weight".tr,
                    style: const TextStyle(fontSize: 20),
                  ),
                  onPressed: () {
                    Get.to(AddWeightPage(animal));
                  },
                )),
          ),
        ],
      ),
    );
  }

  Widget _buildItemAtIndex(Weight w) {
    return Padding(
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
                  _animalRepo.deleteWeight(w);
                }),
                IconButton(
                  onPressed: () {
                    Get.bottomSheet(HeathImageView(w.fileUuids ?? [], w.note));
                  },
                  icon: const Icon(
                    Icons.remove_red_eye,
                    size: 25,
                  ),
                ),
                Text(
                  "${w.weight.toString()} kg",
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                Row(
                  children: [
                    const Icon(Icons.date_range),
                    Text(DateFormat('MM/dd/yyyy, hh:mm a')
                        .format(DateTime.fromMillisecondsSinceEpoch(w.time))),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
