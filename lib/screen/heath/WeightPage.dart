import 'package:dog_datting_client/db/Animal.dart';
import 'package:dog_datting_client/db/heath/Vaccinations.dart';
import 'package:dog_datting_client/db/heath/VetVisits.dart';
import 'package:dog_datting_client/db/heath/Weight.dart';
import 'package:dog_datting_client/screen/heath/addHeath/AddWeightPage.dart';
import 'package:flutter/material.dart';
import 'package:dog_datting_client/db/Animal.dart';
import 'package:dog_datting_client/db/heath/TickProtection.dart';
import 'package:flutter/material.dart';
import 'package:dog_datting_client/dao/HeathDao.dart';

import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:intl/intl.dart';

class WeightPage extends StatelessWidget {
  final Animal animal;

  WeightPage(this.animal);

  final _heathDao = GetIt.I.get<HeathDao>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(animal.name),
      ),
      body: Stack(
        children: [
          StreamBuilder(
              stream: _heathDao.watchWeight(animal.uid),
              builder: (c, s) {
                if (s.hasData && s.data != null && s.data!.isNotEmpty) {
                  return Column(
                    children: [
                      SizedBox(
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
                            return _buildFoodAtIndex(s.data![i]);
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
                    const Text("not have a weight !"),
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
                    "Add weight",
                    style: TextStyle(fontSize: 20),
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

  Widget _buildFoodAtIndex(Weight w) {
    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTap: () {},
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
                    Icons.fastfood_rounded,
                    color: Colors.blue,
                    size: 30,
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Text(
                      //   w.type.name.replaceAll("_", " "),
                      //   style: const TextStyle(fontWeight: FontWeight.bold),
                      // ),
                      Row(
                        children: [
                          const Icon(Icons.date_range),
                          Text(DateFormat('MM/dd/yyyy, hh:mm a').format(
                              DateTime.fromMillisecondsSinceEpoch(w.time))),
                        ],
                      ),
                    ],
                  ),
                  IconButton(
                      onPressed: () {},
                      icon: const Icon(Icons.arrow_forward_ios))
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
