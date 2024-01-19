import 'package:dog_datting_client/db/AnimalType.dart';
import 'package:dog_datting_client/screen/shared/attach_location_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:latlong2/latlong.dart';

final _items = [
  "Mate",
  "Play",
  "Walk",
  "Certified per-sister",
  "Private non-certified pet-sister"
];

final genderPetItems = [
  "Male",
  "Female",
  "Not_different",
];

class UserSearchPage extends StatelessWidget {
  UserSearchPage({super.key});

  final searchRes = [].obs;

  var _location = const LatLng(0.0, 0.0);
  final _startSearch = false.obs;
  final _selectedItem = "Mate".obs;
  final _genderPetItemsSelectedItem = "Male".obs;

  var _selectedType = AnimalType.DOG;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("search".tr),

      ),
      body: Obx(() =>
      searchRes.isNotEmpty ? Column(children: [],): Stack(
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
                        padding: const EdgeInsets.symmetric(vertical: 15),
                        child: DropdownButtonFormField<String>(
                          decoration: InputDecoration(
                            labelText: "i_have_a".tr,
                            border: OutlineInputBorder(
                              borderSide:
                              const BorderSide(width: 3, color: Colors.red),
                              //<-- SEE HERE
                              borderRadius: BorderRadius.circular(5.0),
                            ),
                          ),
                          items: AnimalType.values
                              .map((e) =>
                              DropdownMenuItem<String>(
                                value: e.name,
                                child: Text(e.name.toLowerCase()),
                              ))
                              .toList(),
                          onChanged: (value) {
                            _selectedType = AnimalType.values
                                .where((element) => element.name == value)
                                .first;
                          },
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 15),
                        child: DropdownButtonFormField<String>(
                          decoration: InputDecoration(
                            labelText: "i_looking_pet".tr,
                            border: OutlineInputBorder(
                              borderSide:
                              const BorderSide(width: 3, color: Colors.red),
                              //<-- SEE HERE
                              borderRadius: BorderRadius.circular(5.0),
                            ),
                          ),
                          items: _items
                              .map((e) =>
                              DropdownMenuItem<String>(
                                value: e,
                                child: Text(e.tr),
                              ))
                              .toList(),
                          onChanged: (value) {
                            _selectedItem.value = value!;
                          },
                        ),
                      ),
                      Obx(() =>
                      _selectedItem.value != "Certified per-sister" &&
                          _selectedItem.value !=
                              "Private non-certified pet-sister"
                          ? Padding(
                        padding: const EdgeInsets.symmetric(vertical: 15),
                        child: DropdownButtonFormField<String>(
                          decoration: InputDecoration(
                            labelText: "gender_the_other_pet".tr,
                            border: OutlineInputBorder(
                              borderSide: const BorderSide(
                                  width: 3, color: Colors.red),
                              //<-- SEE HERE
                              borderRadius: BorderRadius.circular(5.0),
                            ),
                          ),
                          items: genderPetItems
                              .map((e) =>
                              DropdownMenuItem<String>(
                                value: e,
                                child: Text(e.tr),
                              ))
                              .toList(),
                          onChanged: (value) {
                            _genderPetItemsSelectedItem.value = value!;
                          },
                        ),
                      )
                          : const SizedBox.shrink()),
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 15),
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
                height: 40,
                child: ElevatedButton(
                    style:
                    ElevatedButton.styleFrom(backgroundColor: Colors.green),
                    onPressed: () async {
                      _startSearch.value = true;

                      _startSearch.value = false;
                    },
                    child: Obx(() =>
                    _startSearch.value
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
    );
  }
}
