import 'package:dog_datting_client/db/Place.dart';
import 'package:dog_datting_client/repo/account_repo.dart';
import 'package:dog_datting_client/repo/place_repo.dart';

import 'package:dog_datting_client/screen/place_ui.dart';
import 'package:dog_datting_client/screen/new_place_page.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:get_it/get_it.dart';
import 'package:get/get.dart';

class PlacesPage extends StatefulWidget {
  const PlacesPage({super.key});

  @override
  State<PlacesPage> createState() => _PlacesPageState();
}

class _PlacesPageState extends State<PlacesPage> {
  final _placeRepo = GetIt.I.get<PlaceRepo>();
  final _accountRepo = GetIt.I.get<AccountRepo>();
  final _textController = TextEditingController();
  final List<Place> _filteredPlaces = <Place>[].obs;
  final List<Place> _places = <Place>[];
  final _fabIsVisible = true.obs;
  final _searchVisible = false.obs;
  ScrollController controller = ScrollController();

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
      _searchVisible.value = _textController.text.isNotEmpty;
      if (_textController.text.isEmpty) {
        _filteredPlaces.clear();
        _filteredPlaces.addAll(_places);
      }
    });
    controller.addListener(() => _fabIsVisible.value =
        controller.position.userScrollDirection == ScrollDirection.forward);
    super.initState();
  }

  void _search() {
    var q = _textController.text.toLowerCase();
    _filteredPlaces.clear();
    _filteredPlaces.addAll(_places.where((element) =>
        element.description.toLowerCase().contains(q) ||
        element.type.map((e) => e.name).join().toLowerCase().contains(q)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
        floatingActionButton: Padding(
          padding: const EdgeInsets.only(bottom: 50),
          child: Obx(() => AnimatedOpacity(
                duration: const Duration(milliseconds: 100),
                opacity: _fabIsVisible.value ? 1 : 0,
                child: FloatingActionButton(
                    backgroundColor: Colors.green,
                    child: const Icon(Icons.add_home_work_outlined),
                    onPressed: () {
                      Get.to(() => const NewPlacePage(),
                          transition: Transition.zoom,
                          duration: const Duration(milliseconds: 500));
                    }),
              )),
        ),
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
          child: Column(
            children: [
              TextFormField(
                controller: _textController,
                decoration: InputDecoration(
                  label: Text("search".tr),
                  border: OutlineInputBorder(
                    borderSide: const BorderSide(width: 3, color: Colors.red),
                    //<-- SEE HERE
                    borderRadius: BorderRadius.circular(30.0),
                  ),
                  suffixIcon: Obx(() => _searchVisible.value
                      ? IconButton(
                          onPressed: () {
                            _search();
                          },
                          icon: const Icon(Icons.search))
                      : const SizedBox.shrink()),
                  prefixIcon: const Icon(Icons.search),
                ),
              ),
              Obx(() => Expanded(
                    child: ListView.separated(
                      controller: controller,
                      itemCount: _filteredPlaces.length,
                      itemBuilder: (c, index) => PlaceUi(
                        place: _filteredPlaces[index],
                        showSendMessage: true,
                        showDelete: _filteredPlaces[index].owner ==
                            _accountRepo.currentUserId,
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
          ),
        ));
  }
}
