import 'package:dog_datting_client/db/User.dart';
import 'package:dog_datting_client/repo/UserRepo.dart';
import 'package:dog_datting_client/screen/CircleAvatr.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:get/get.dart';


class AddFriendPage extends StatelessWidget {
  AddFriendPage({super.key});

  var _userRepo = GetIt.I.get<UserRepo>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Add Friends"),
      ),
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.person_add_alt_outlined),
        onPressed: () {},
      ),
      body: Column(
        children: [
          FutureBuilder(
              future: _userRepo.getAll(),
              builder: (c, u) {
                if (u.hasData && u.data != null && u.data!.isNotEmpty) {
                  return Expanded(
                    child: ListView.builder(
                        itemCount: u.data!.length,
                        itemBuilder: (c, i) {
                          User user = u.data![i];
                          return Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: GestureDetector(
                              child: Container(
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  border: Border.all(color: Colors.black),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      Avatar(
                                        user.userId,
                                        r: 33,
                                      ),
                                      SizedBox(
                                        width: 25,
                                      ),
                                      Text(
                                        user.name ?? "",
                                        style: TextStyle(
                                            fontSize: 21,
                                            fontWeight: FontWeight.w400),
                                      )
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          );
                        }),
                  );
                }
                return const Center(
                  child: CircularProgressIndicator(),
                );
              })
        ],
      ),
    );
  }
}
