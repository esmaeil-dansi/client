import 'package:dog_datting_client/db/AnimalType.dart';
import 'package:dog_datting_client/utils/breeds.dart';

import 'package:get/get.dart';
import 'package:flutter/material.dart';

class AnimalBreedSelectionPage extends StatefulWidget {
  const AnimalBreedSelectionPage(
      {required this.onSelected, super.key, required this.animalType});

  final Function(String) onSelected;
  final AnimalType animalType;

  @override
  State<AnimalBreedSelectionPage> createState() => _StateSelectionPageState();
}

class _StateSelectionPageState extends State<AnimalBreedSelectionPage> {
  final TextEditingController _textEditingController = TextEditingController();
  var allBreed = <String>[];
  var breeds = <String>[].obs;

  @override
  void initState() {
    switch (widget.animalType) {
      case AnimalType.HORSE:
        allBreed = HorseBreeds;
        break;
      case AnimalType.DOG:
        allBreed = DogBreeds;
        break;
      case AnimalType.CAT:
        allBreed = CatBreeds;
        break;
      case AnimalType.RABBIT:
        allBreed = RabbitBreeds;
        break;
    }
    breeds.addAll(allBreed);
    _textEditingController.addListener(() {
      String term = _textEditingController.text.toLowerCase();
      breeds.clear();
      if (term.isEmpty) {
        breeds.addAll(allBreed);
      } else {
        breeds.addAll(allBreed
            .where((element) => element.toLowerCase().contains(term))
            .toList());
      }
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: TextField(
          controller: _textEditingController,
          style: const TextStyle(color: Colors.white),
          cursorColor: Colors.white,
          decoration: InputDecoration(
            hintText: '${'search'.tr}...',
            hintStyle: const TextStyle(color: Colors.white54),
            border: InputBorder.none,
          ),
          onChanged: (value) {
            // Perform search functionality here
          },
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Obx(() => ListView.separated(
            shrinkWrap: true,
            itemBuilder: (c, i) {
              return GestureDetector(
                behavior: HitTestBehavior.translucent,
                onTap: () {
                  widget.onSelected(breeds[i]);
                  Get.back();
                },
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(breeds[i]),
                ),
              );
            },
            separatorBuilder: (_, __) => const Divider(),
            itemCount: breeds.length)),
      ),
    );
  }
}
