import 'package:dog_datting_client/db/AnimalType.dart';
import 'package:dog_datting_client/utils/breeds.dart';

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';

import 'package:rxdart/rxdart.dart';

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
  List<String> allBreed = [];
  BehaviorSubject<List<String>> breeds = BehaviorSubject.seeded([]);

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
    breeds.add(allBreed);
    _textEditingController.addListener(() {
      String term = _textEditingController.text;
      if (term.isEmpty) {
        breeds.add(allBreed);
      } else {
        breeds.add(allBreed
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
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.deepPurple, Colors.purple.shade300],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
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
        child: StreamBuilder<List<String>>(
            stream: breeds.stream,
            initialData: const [],
            builder: (context, snapshot) {
              return ListView.separated(
                  shrinkWrap: true,
                  itemBuilder: (c, i) {
                    return GestureDetector(
                      behavior: HitTestBehavior.translucent,
                      onTap: () {
                        widget.onSelected(snapshot.data![i]);
                        Get.back();
                      },
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(snapshot.data![i]),
                      ),
                    );
                  },
                  separatorBuilder: (_, __) => const Divider(),
                  itemCount: snapshot.data!.length);
            }),
      ),
    );
  }
}
