import 'package:dog_datting_client/db/Place.dart';
import 'package:dog_datting_client/repo/PlaceRepo.dart';
import 'package:dog_datting_client/screen/NewPostPage.dart';
import 'package:dog_datting_client/screen/PlaceUi.dart';
import 'package:dog_datting_client/screen/newPlacePage.dart';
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

  @override
  void initState() {
    _placeRepo.fetchPlaces();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
        floatingActionButton: Padding(
          padding: const EdgeInsets.all(3.0),
          child: FloatingActionButton(
              backgroundColor: Colors.green,
              child: const Icon(Icons.add_home_work_outlined),
              onPressed: () {
                Get.to(() => const NewPlacePage(),
                    transition: Transition.zoom,
                    duration: const Duration(milliseconds: 500));
              }),
        ),
        body: StreamBuilder<List<Place>?>(
            stream: _placeRepo.watch(),
            builder: (context, snapshot) {
              if (snapshot.hasData &&
                  snapshot.data != null &&
                  snapshot.data!.isNotEmpty) {
                return Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: SizedBox(
                        height: 60,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          child: TextFormField(
                            decoration: InputDecoration(
                                label: const Text("search"),
                                border: OutlineInputBorder(
                                  borderSide: const BorderSide(
                                      width: 3, color: Colors.red),
                                  //<-- SEE HERE
                                  borderRadius: BorderRadius.circular(20.0),
                                ),
                                prefixIcon: const Icon(Icons.search),
                                suffix: GestureDetector(
                                  onTap: () {
                                    // Navigator.push(context, MaterialPageRoute(builder: ));
                                  },
                                  child: const Row(
                                    mainAxisAlignment: MainAxisAlignment.end,
                                    children: [
                                      SizedBox(
                                          height: 30,
                                          child: VerticalDivider(
                                            color: Colors.blueGrey,
                                          )),
                                      Icon(
                                        CupertinoIcons.location_solid,
                                        size: 18,
                                      ),
                                      Text("2 city"),
                                    ],
                                  ),
                                )),
                          ),
                        ),
                      ),
                    ),
                    Expanded(
                      child: ListView.separated(
                        itemCount: snapshot.data!.length,
                        itemBuilder: (c, index) => PlaceUi(
                          place: snapshot.data![index],
                          showSendMessage: true,
                        ),
                        separatorBuilder: (BuildContext context, int index) {
                          return const Divider(
                            height: 2,
                          );
                        },
                      ),
                    ),
                  ],
                );
              }
              return const Center(child: CircularProgressIndicator());
            }));
  }
}
