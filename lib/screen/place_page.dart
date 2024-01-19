import 'package:dog_datting_client/db/Place.dart';
import 'package:dog_datting_client/repo/place_repo.dart';

import 'package:dog_datting_client/screen/place_ui.dart';
import 'package:dog_datting_client/screen/new_place_page.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:get/get.dart';

class PlacesPage extends StatefulWidget {
  const PlacesPage({super.key});

  @override
  State<PlacesPage> createState() => _PlacesPageState();
}

class _PlacesPageState extends State<PlacesPage> {
  final _placeRepo = GetIt.I.get<PlaceRepo>();
  final _textController = TextEditingController();
  final List<Place> _filteredPlaces = <Place>[].obs;
  final List<Place> _places = <Place>[];

  @override
  void initState() {
    _placeRepo.fetchPlaces();
    _placeRepo.watch().listen((event) {
      _places.clear();
      _places.addAll(event ?? []);
      _filteredPlaces.clear();
      _filteredPlaces.addAll(_places);
    });

    _textController.addListener(() {
      var q = _textController.text;
      _filteredPlaces.clear();
      if (q.isEmpty) {
        _filteredPlaces.addAll(_places);
      } else {
        _filteredPlaces.addAll(
            _places.where((element) => element.description.contains(q)));
      }
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
        floatingActionButton: Padding(
          padding: const EdgeInsets.only(bottom: 50),
          child: FloatingActionButton(
              backgroundColor: Colors.green,
              child: const Icon(Icons.add_home_work_outlined),
              onPressed: () {
                Get.to(() => const NewPlacePage(),
                    transition: Transition.zoom,
                    duration: const Duration(milliseconds: 500));
              }),
        ),
        body: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: SizedBox(
                height: 60,
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  child: TextFormField(
                    controller: _textController,
                    decoration: InputDecoration(
                      label: Text("search".tr),
                      border: OutlineInputBorder(
                        borderSide:
                            const BorderSide(width: 3, color: Colors.red),
                        //<-- SEE HERE
                        borderRadius: BorderRadius.circular(20.0),
                      ),
                      prefixIcon: const Icon(Icons.search),
                      // suffix: GestureDetector(
                      //   onTap: () {
                      //     // Navigator.push(context, MaterialPageRoute(builder: ));
                      //   },
                      //   child: const Row(
                      //     mainAxisAlignment: MainAxisAlignment.end,
                      //     children: [
                      //       SizedBox(
                      //           height: 30,
                      //           child: VerticalDivider(
                      //             color: Colors.blueGrey,
                      //           )),
                      //       Icon(
                      //         CupertinoIcons.location_solid,
                      //         size: 18,
                      //       ),
                      //       Text("2 city"),
                      //     ],
                      //   ),
                      // )
                    ),
                  ),
                ),
              ),
            ),
            Obx(() => Expanded(
                  child: ListView.separated(
                    itemCount: _filteredPlaces.length,
                    itemBuilder: (c, index) => PlaceUi(
                      place: _filteredPlaces[index],
                      showSendMessage: true,
                    ),
                    separatorBuilder: (BuildContext context, int index) {
                      return const Divider(
                        height: 3,
                        thickness: 3,
                      );
                    },
                  ),
                ))
          ],
        ));
  }
}
