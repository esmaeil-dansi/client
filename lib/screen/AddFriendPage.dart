import 'package:dog_datting_client/db/User.dart';
import 'package:dog_datting_client/repo/UserRepo.dart';
import 'package:dog_datting_client/screen/CircleAvatr.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:get/get.dart';

class AddFriendPage extends StatelessWidget {
  AddFriendPage({super.key});

  final _userRepo = GetIt.I.get<UserRepo>();

  final RxList<String> _selected = (<String>[]).obs;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Add Friends"),
      ),
      floatingActionButton: Obx(() => _selected.isNotEmpty
          ? FloatingActionButton(
              child: const Icon(Icons.person_add_alt_outlined),
              onPressed: () {
                _userRepo.addFriends(_selected);
                Get.back();
              },
            )
          : SizedBox.shrink()),
      body: Column(
        children: [
          FutureBuilder(
              future: _userRepo.getAll(),
              builder: (c, u) {
                if (u.hasData && u.data != null && u.data!.isNotEmpty) {
                  return Expanded(
                    child: Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: TextFormField(
                            decoration: InputDecoration(
                              label: const Text("search"),
                              border: OutlineInputBorder(
                                borderSide: const BorderSide(
                                    width: 3, color: Colors.red),
                                //<-- SEE HERE
                                borderRadius: BorderRadius.circular(
                                  30.0,
                                ),
                              ),
                              prefixIcon: const Icon(Icons.search),
                            ),
                          ),
                        ),
                        Expanded(
                          child: ListView.builder(
                              itemCount: u.data!.length,
                              itemBuilder: (c, i) {
                                User user = u.data![i];
                                return Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Obx(() => GestureDetector(
                                        behavior: HitTestBehavior.translucent,
                                        onTap: () {
                                          if (_selected.contains(user.userId)) {
                                            _selected.remove(user.userId);
                                          } else {
                                            _selected.add(user.userId);
                                          }
                                          print(_selected.length);
                                          // _selected = _selected;
                                        },
                                        child: Container(
                                          decoration: BoxDecoration(
                                            color:
                                                _selected.contains(user.userId)
                                                    ? Colors.black26
                                                    : Colors.white,
                                            border:
                                                Border.all(color: Colors.black),
                                            borderRadius:
                                                BorderRadius.circular(10),
                                          ),
                                          child: Padding(
                                            padding: const EdgeInsets.all(8.0),
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.start,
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
                                                      fontWeight:
                                                          FontWeight.w400),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      )),
                                );
                              }),
                        ),
                      ],
                    ),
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
