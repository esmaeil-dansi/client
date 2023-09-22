import 'package:dog_datting_client/db/User.dart';
import 'package:dog_datting_client/repo/AccountRepo.dart';
import 'package:dog_datting_client/repo/UserRepo.dart';
import 'package:dog_datting_client/screen/CircleAvatar.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:get/get.dart';

class AddFriendPage extends StatefulWidget {
  const AddFriendPage({super.key});

  @override
  State<AddFriendPage> createState() => _AddFriendPageState();
}

class _AddFriendPageState extends State<AddFriendPage> {
  final _userRepo = GetIt.I.get<UserRepo>();
  final _accountRepo = GetIt.I.get<AccountRepo>();

  final RxList<String> _selected = (<String>[]).obs;

  void _fetch() async {
    var res = await _userRepo.getFriends();
    if (res != null) _selected.addAll(res.map((e) => e.userId));
  }

  @override
  void initState() {
    _fetch();

    _userRepo.getAllUser();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: const FractionalOffset(0.0, 0.0),
              end: const FractionalOffset(1.0, 1.0),
              colors: <Color>[
                Colors.deepPurple.shade400,
                Colors.blue,
              ],
              stops: const <double>[0.0, 1.0],
              tileMode: TileMode.decal,
            ),
          ),
        ),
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
          : const SizedBox.shrink()),
      body: Column(
        children: [
          StreamBuilder(
              stream: _userRepo.watchAll(),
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
                                if (user.userId != _accountRepo.currentUserId) {
                                  return Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Obx(() => GestureDetector(
                                          behavior: HitTestBehavior.translucent,
                                          onTap: () {
                                            if (_selected
                                                .contains(user.userId)) {
                                              _selected.remove(user.userId);
                                            } else {
                                              _selected.add(user.userId);
                                            }
                                            print(_selected.length);
                                            // _selected = _selected;
                                          },
                                          child: Container(
                                            decoration: BoxDecoration(
                                              color: _selected
                                                      .contains(user.userId)
                                                  ? Colors.black26
                                                  : Colors.white,
                                              border: Border.all(
                                                  color: Colors.black),
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                            ),
                                            child: Padding(
                                              padding:
                                                  const EdgeInsets.all(8.0),
                                              child: Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.start,
                                                children: [
                                                  Avatar(
                                                    user.userId,
                                                    r: 33,
                                                  ),
                                                  const SizedBox(
                                                    width: 25,
                                                  ),
                                                  Text(
                                                    user.name ?? "",
                                                    style: const TextStyle(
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
                                } else {
                                  return const SizedBox.shrink();
                                }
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
