import 'package:dog_datting_client/db/AnimalType.dart';
import 'package:dog_datting_client/db/Location.dart';
import 'package:dog_datting_client/db/User.dart';
import 'package:dog_datting_client/models/user_search_req.dart';
import 'package:dog_datting_client/screen/search/user_search_res_page.dart';
import 'package:dog_datting_client/screen/shared/attach_location_widget.dart';
import 'package:dog_datting_client/services/user_service.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:get_it/get_it.dart';
import 'package:latlong2/latlong.dart';

final _items = [
  "Mate",
  "Play",
  "Walk",
  "Certified pet-sitter",
  "Private non-certified pet-sitter"
];

final genderPetItems = [
  "Male",
  "Female",
  "Not_different",
];

class UserSearchPage extends StatelessWidget {
  UserSearchPage({super.key});

  final searchRes = <User>[].obs;
  var _location = const LatLng(0.0, 0.0);
  var _selectedType = AnimalType.DOG;
  final _startSearch = false.obs;
  final _lookSelectedItem = "Mate".obs;
  final _genderPetItemsSelectedItem = "".obs;

  final _userService = GetIt.I.get<UserService>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "search".tr,
        ),
        actions: [
          Obx(() => searchRes.isEmpty
              ? const SizedBox()
              : IconButton(
                  onPressed: () {
                    searchRes.clear();
                  },
                  icon: const Icon(
                    Icons.search_outlined,
                    size: 24,
                  )))
        ],
      ),
      body:  AnimatedSwitcher(
      duration: Duration(milliseconds: 1000),
      transitionBuilder: (child, animation) {
        return FadeTransition(
          opacity: animation,
          child: child,
        );
      },
      child: Obx(() => searchRes.isNotEmpty
          ? UserSearchResPage(
        searchRes,
        key: Key("2"),
      )
          : Stack(
        key: Key("1"),
        children: [
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: Center(
              child: Container(
                decoration: BoxDecoration(
                    border: Border.all(color: Get.theme.primaryColor),
                    borderRadius: BorderRadius.circular(20)),
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Padding(
                        padding:
                        const EdgeInsets.symmetric(vertical: 15),
                        child: DropdownButtonFormField<String>(
                          decoration: InputDecoration(
                            labelText: "i_have_a".tr,
                            border: OutlineInputBorder(
                              borderSide: const BorderSide(
                                  width: 3, color: Colors.red),
                              //<-- SEE HERE
                              borderRadius: BorderRadius.circular(5.0),
                            ),
                          ),
                          items: AnimalType.values
                              .map((e) => DropdownMenuItem<String>(
                            value: e.name,
                            child: Text(e.name.toLowerCase()),
                          ))
                              .toList(),
                          onChanged: (value) {
                            _selectedType = AnimalType.values
                                .where(
                                    (element) => element.name == value)
                                .first;
                          },
                        ),
                      ),
                      Padding(
                        padding:
                        const EdgeInsets.symmetric(vertical: 15),
                        child: DropdownButtonFormField<String>(
                          decoration: InputDecoration(
                            labelText: "i_looking_pet".tr,
                            border: OutlineInputBorder(
                              borderSide: const BorderSide(
                                  width: 3, color: Colors.red),
                              //<-- SEE HERE
                              borderRadius: BorderRadius.circular(5.0),
                            ),
                          ),
                          items: _items
                              .map((e) => DropdownMenuItem<String>(
                            value: e,
                            child: Text(e.tr),
                          ))
                              .toList(),
                          onChanged: (value) {
                            if (value == "Certified pet-sitter" ||
                                value ==
                                    "Private non-certified pet-sitter") {
                              _genderPetItemsSelectedItem.value = "";
                            }

                            _lookSelectedItem.value = value!;
                          },
                        ),
                      ),
                      Obx(() => _lookSelectedItem.value !=
                          "Certified pet-sitter" &&
                          _lookSelectedItem.value !=
                              "Private non-certified pet-sitter"
                          ? Padding(
                        padding: const EdgeInsets.symmetric(
                            vertical: 15),
                        child: DropdownButtonFormField<String>(
                          decoration: InputDecoration(
                            labelText: "gender_the_other_pet".tr,
                            border: OutlineInputBorder(
                              borderSide: const BorderSide(
                                  width: 3, color: Colors.red),
                              //<-- SEE HERE
                              borderRadius:
                              BorderRadius.circular(5.0),
                            ),
                          ),
                          items: genderPetItems
                              .map(
                                  (e) => DropdownMenuItem<String>(
                                value: e,
                                child: Text(e.tr),
                              ))
                              .toList(),
                          onChanged: (value) {
                            _genderPetItemsSelectedItem.value =
                            value!;
                          },
                        ),
                      )
                          : const SizedBox.shrink()),
                      Padding(
                        padding:
                        const EdgeInsets.symmetric(vertical: 15),
                        child: SelectLocation(
                          showDetails: false,
                          onSelected: (_) => _location = _,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Align(
              alignment: Alignment.bottomCenter,
              child: SizedBox(
                width: double.infinity,
                height: 60,
                child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green),
                    onPressed: () async {
                      _startSearch.value = true;
                      var result = await _userService.searchInUsers(
                          UserSearchReq(
                              have: _selectedType.name.toUpperCase(),
                              looking: _lookSelectedItem.value,
                              location: Location(
                                  lat: _location.latitude,
                                  lon: _location.longitude),
                              gender: _genderPetItemsSelectedItem
                                  .value ==
                                  "Not_different"
                                  ? ""
                                  : _genderPetItemsSelectedItem.value
                                  .toUpperCase()));
                      if (result.isNotEmpty) {
                        searchRes.clear();
                        searchRes.addAll(result);
                      } else {
                        Fluttertoast.showToast(
                            msg: "no_results_found".tr);
                      }

                      _startSearch.value = false;
                    },
                    child: Obx(() => _startSearch.value
                        ? const SizedBox(
                      height: 30,
                      child: Center(
                        child: CircularProgressIndicator(),
                      ),
                    )
                        : Text(
                      "Search".tr,
                      style: const TextStyle(fontSize: 18),
                    ))),
              ),
            ),
          )
        ],
      )),
    )

    );
  }
}
