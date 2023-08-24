import 'package:dog_datting_client/dao/DoctorDao.dart';
import 'package:dog_datting_client/db/Doctor.dart';
import 'package:dog_datting_client/screen/ChatPage.dart';
import 'package:dog_datting_client/screen/NewPostPage.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';

import '../db/Chat.dart';

class DoctorPage extends StatefulWidget {
  const DoctorPage({super.key});

  @override
  State<DoctorPage> createState() => _DoctorPageState();
}

class _DoctorPageState extends State<DoctorPage> {
  final _doctorDao = GetIt.I.get<DoctorDao>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      floatingActionButton: Padding(
        padding: const EdgeInsets.all(3.0),
        child: FloatingActionButton(
          backgroundColor: Colors.blueGrey,
          child: const Icon(IconData(0xf1be, fontFamily: 'MaterialIcons')),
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
                return const NewPostPage();
              },
            ),
          ),
        ),
      ),
      body: StreamBuilder<List<Doctor>>(
        stream: _doctorDao.watch(),
        builder: (c, d) {
          if (d.hasData && d.data != null && d.data!.isNotEmpty) {
            return ListView.builder(
                itemCount: d.data!.length,
                itemBuilder: (c, i) {
                  return GestureDetector(
                    onTap: () => Navigator.of(context).push(MaterialPageRoute(
                        builder: (c) => ChatPage(chatId: "1234"))),
                    child: Padding(
                      padding: const EdgeInsets.all(10.0),
                      child: Container(
                        decoration: BoxDecoration(
                          border:
                              Border.all(width: 1, color: Colors.greenAccent),
                          borderRadius:
                              BorderRadius.circular(10), //<-- SEE HERE
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: CircleAvatar(
                                radius: 40,
                                backgroundImage:
                                    Image.network(d.data![i].avatarId).image,
                              ),
                            ),
                            Column(
                              children: [
                                Text(
                                  d.data![i].name,
                                  style: TextStyle(fontSize: 23),
                                ),
                                Text(d.data![i].info),
                              ],
                            ),
                            Padding(
                              padding: const EdgeInsets.only(right: 10, top: 2),
                              child: RatingBarIndicator(
                                rating: d.data![i].rate,
                                itemBuilder: (context, index) => Icon(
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
                });
          }
          return CircularProgressIndicator();
        },
      ),
    );
  }
}
