import 'package:dog_datting_client/dao/DoctorDao.dart';
import 'package:dog_datting_client/db/Doctor.dart';
import 'package:dog_datting_client/screen/ChatPage.dart';
import 'package:dog_datting_client/screen/newDoctorPage.dart';
import 'package:dog_datting_client/services/doctorService.dart';
import 'package:dog_datting_client/utils/locationUtils.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';

class DoctorPage extends StatefulWidget {
  const DoctorPage({super.key});

  @override
  State<DoctorPage> createState() => _DoctorPageState();
}

class _DoctorPageState extends State<DoctorPage> {
  final _doctorDao = GetIt.I.get<DoctorDao>();
  final _doctorService = GetIt.I.get<DoctorService>();

  @override
  void initState() {
    _doctorService.fetchDoctors();
    super.initState();
  }

  final _locationUtils = GetIt.I.get<LocationUtils>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      floatingActionButton: Padding(
        padding: const EdgeInsets.all(3.0),
        child: FloatingActionButton(
          backgroundColor: Colors.green,
          child: const Icon(
            IconData(0xf1be, fontFamily: 'MaterialIcons'),
            color: Colors.white,
          ),
          onPressed: () => Navigator.push(
            context,
            PageRouteBuilder(
              transitionsBuilder:
                  (context, animation, secondaryAnimation, child) {
                return ScaleTransition(
                  alignment: Alignment.bottomCenter,
                  scale: Tween<double>(begin: 0, end: 1).animate(
                    CurvedAnimation(
                      parent: animation,
                      curve: Curves.easeInCubic,
                    ),
                  ),
                  child: child,
                );
              },
              transitionDuration: const Duration(milliseconds: 300),
              pageBuilder: (BuildContext context, Animation<double> animation,
                  Animation<double> secondaryAnimation) {
                return const NewDoctorPage();
              },
            ),
          ),
        ),
      ),
      body: StreamBuilder<List<Doctor>>(
        stream: _doctorDao.watch(),
        builder: (c, d) {
          if (d.hasData && d.data != null && d.data!.isNotEmpty) {
            return Padding(
              padding: const EdgeInsets.only(
                  left: 10, right: 10, top: 14, bottom: 5),
              child: Column(
                children: [
                  TextFormField(
                    decoration: InputDecoration(
                        label: const Text("search"),
                        border: OutlineInputBorder(
                          borderSide:
                              const BorderSide(width: 3, color: Colors.red),
                          //<-- SEE HERE
                          borderRadius: BorderRadius.circular(30.0,),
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
                                  height: 22,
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
                  Expanded(
                    child: ListView.builder(
                        itemCount: d.data!.length,
                        itemBuilder: (c, i) {
                          return GestureDetector(
                            onTap: () => Navigator.of(context).push(
                                MaterialPageRoute(
                                    builder: (c) =>
                                        ChatPage(chatId: d.data![i].ownerId))),
                            child: Padding(
                              padding: const EdgeInsets.all(10.0),
                              child: Container(
                                decoration: BoxDecoration(
                                  border:
                                      Border.all(width: 1, color: Colors.green),
                                  borderRadius:
                                      BorderRadius.circular(10), //<-- SEE HERE
                                ),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: CircleAvatar(
                                        radius: 40,
                                        backgroundImage:
                                            Image.network(d.data![i].avatarInfo)
                                                .image,
                                      ),
                                    ),
                                    Column(
                                      children: [
                                        Column(
                                          children: [
                                            Text(
                                              d.data![i].name,
                                              style:
                                                  const TextStyle(fontSize: 23),
                                            ),
                                            Text(d.data![i].description),
                                          ],
                                        ),
                                        Row(
                                          children: [
                                            Icon(Icons.location_on),
                                            FutureBuilder<String?>(
                                                future: _locationUtils
                                                    .getNameOfLocation(
                                                        longitude: d.data![i]
                                                            .location.lon,
                                                        latitude: d.data![i]
                                                            .location.lat),
                                                builder: (context, snapshot) {
                                                  return Text(snapshot
                                                              .hasData &&
                                                          snapshot.data != null
                                                      ? snapshot.data!
                                                      : "");
                                                }),
                                          ],
                                        )
                                      ],
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.only(
                                          right: 10, top: 2),
                                      child: RatingBarIndicator(
                                        rating: double.parse(
                                            d.data![i].rate.toString()),
                                        itemBuilder: (context, index) =>
                                            const Icon(
                                          Icons.star,
                                          color: Colors.amber,
                                        ),
                                        itemCount: 5,
                                        itemSize: 16.0,
                                        direction: Axis.vertical,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        }),
                  ),
                ],
              ),
            );
          }
          return Center(child: CircularProgressIndicator());
        },
      ),
    );
  }
}
