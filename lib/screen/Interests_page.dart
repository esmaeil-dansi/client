import 'package:dog_datting_client/db/User.dart';
import 'package:dog_datting_client/repo/account_repo.dart';
import 'package:dog_datting_client/repo/user_repo.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:get/get.dart';

class InterestsPage extends StatefulWidget {
  final User user;

  const InterestsPage({required this.user, super.key});

  @override
  State<InterestsPage> createState() => _InterestsPageState();
}

class _InterestsPageState extends State<InterestsPage> {
  final _userRepo = GetIt.I.get<UserRepo>();
  final _accountRepo = GetIt.I.get<AccountRepo>();

  final _nameTextController = TextEditingController();

  final _topic = "".obs;

  var ui = <String>[].obs;

  @override
  void initState() {
    ui.addAll(widget.user.interests ?? []);
    _userRepo.fetchTopics();
    _nameTextController.addListener(() {
      _topic.update((val) {
        _topic.value = _nameTextController.text;
      });
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("My interests".tr),
      ),
      body: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            SizedBox(
              height: Get.height * 0.8,
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(
                          left: 8, right: 8, bottom: 50, top: 10),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Padding(
                              padding: EdgeInsets.all(8.0),
                              child: InputDecorator(
                                decoration: InputDecoration(
                                  labelText: 'My_interests'.tr,
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(10.0),
                                  ),
                                ),
                                child: Container(
                                  constraints: const BoxConstraints(
                                    minHeight: 10.0,
                                    maxHeight: 130.0,
                                  ),
                                  child: Obx(
                                    () => ui.isNotEmpty
                                        ? GridView.builder(
                                            gridDelegate:
                                                const SliverGridDelegateWithFixedCrossAxisCount(
                                              crossAxisCount: 2,
                                              childAspectRatio: 3,
                                            ),
                                            itemCount: ui.length,
                                            itemBuilder: (c, index) {
                                              return Padding(
                                                padding: const EdgeInsets.only(
                                                    left: 2),
                                                child: TextButton(
                                                  onPressed: () {
                                                    ui.removeAt(
                                                        ui.length - 1 - index);
                                                  },
                                                  child: Padding(
                                                    padding:
                                                        const EdgeInsets.all(
                                                            4.0),
                                                    child: Container(
                                                      decoration: BoxDecoration(
                                                        color: Colors.white,
                                                        border: Border.all(
                                                            color:
                                                                Colors.black),
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(7),
                                                      ),
                                                      child: Padding(
                                                        padding:
                                                            const EdgeInsets
                                                                .all(3.0),
                                                        child: Row(
                                                          // crossAxisAlignment:
                                                          //     CrossAxisAlignment.start,
                                                          mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .spaceAround,
                                                          children: [
                                                            SizedBox(
                                                              width: 90,
                                                              child: Text(
                                                                maxLines: 4,
                                                                ui[ui.length -
                                                                    1 -
                                                                    index],
                                                                overflow:
                                                                    TextOverflow
                                                                        .clip,
                                                                style:
                                                                    const TextStyle(
                                                                        fontSize:
                                                                            14),
                                                              ),
                                                            ),
                                                            GestureDetector(
                                                                onTap: () {
                                                                  ui.removeAt(
                                                                      ui.length -
                                                                          1 -
                                                                          index);
                                                                },
                                                                child: const Icon(
                                                                    Icons
                                                                        .close))
                                                          ],
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              );
                                            },
                                          )
                                        : Center(
                                            child: Text(
                                            "you_not_have_interests".tr,
                                            // style: TextStyle(
                                            //     color: Colors.black26),
                                          )),
                                  ),
                                ),
                              )),
                          const SizedBox(
                            height: 10,
                          ),
                          Obx(() => _topic.value.isNotEmpty &&
                                  _accountRepo.isAdmin
                              ? Row(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    TextButton(
                                        onPressed: () {
                                          _userRepo.createTopic(
                                              _nameTextController.value.text);
                                          _nameTextController.clear();
                                        },
                                        child: Container(
                                            height: 40,
                                            decoration: BoxDecoration(
                                              color: Colors.white,
                                              border: Border.all(
                                                  color: Colors.black),
                                              borderRadius:
                                                  BorderRadius.circular(7),
                                            ),
                                            child: Padding(
                                              padding:
                                                  const EdgeInsets.all(8.0),
                                              child: Text(
                                                  "+${"create_new_topic".tr}"),
                                            ))),
                                  ],
                                )
                              : const SizedBox(
                                  height: 50,
                                )),
                          const SizedBox(
                            height: 10,
                          ),
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: TextFormField(
                              controller: _nameTextController,
                              maxLines: 1,
                              minLines: 1,
                              maxLength: 20,
                              decoration: InputDecoration(
                                hintText: "type new interests".tr,
                                prefix: Obx(() => _topic.value.isNotEmpty
                                    ? Padding(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 10),
                                        child: GestureDetector(
                                            behavior:
                                                HitTestBehavior.translucent,
                                            onTap: () {
                                              _nameTextController.clear();
                                              _topic.value = "";
                                            },
                                            child: const Icon(
                                                CupertinoIcons.clear_circled)),
                                      )
                                    : const SizedBox.shrink()),
                                suffix: Obx(() => _topic.value.isNotEmpty
                                    ? GestureDetector(
                                        onTap: () {
                                          ui.add(_topic.value);
                                          _nameTextController.clear();
                                        },
                                        child: const Icon(
                                          CupertinoIcons.add_circled,
                                          size: 28,
                                        ))
                                    : const SizedBox.shrink()),
                                border: OutlineInputBorder(
                                  borderSide: const BorderSide(
                                      width: 3, color: Colors.black12),
                                  borderRadius: BorderRadius.circular(5.0),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(
                            height: 6,
                          ),
                          StreamBuilder(
                              stream: _userRepo.watchAllInterests(),
                              builder: (c, s) {
                                if (s.hasData &&
                                    s.data != null &&
                                    s.data!.isNotEmpty) {
                                  return InputDecorator(
                                    decoration: InputDecoration(
                                      labelText: 'Topics'.tr,
                                      border: OutlineInputBorder(
                                        borderRadius:
                                            BorderRadius.circular(10.0),
                                      ),
                                    ),
                                    child: ConstrainedBox(
                                      constraints: const BoxConstraints(
                                        minHeight: 40.0,
                                        maxHeight: 200.0,
                                      ),
                                      child: GridView.builder(
                                          gridDelegate:
                                              const SliverGridDelegateWithFixedCrossAxisCount(
                                            crossAxisCount: 2,
                                            childAspectRatio: 4,
                                          ),
                                          itemCount: s.data?.length,
                                          itemBuilder: (context, index) {
                                            return Padding(
                                              padding:
                                                  const EdgeInsets.all(5.0),
                                              child: GestureDetector(
                                                behavior:
                                                    HitTestBehavior.translucent,
                                                onTap: () {
                                                  if (!ui.contains(
                                                      s.data![index].name)) {
                                                    ui.add(s.data![index].name);
                                                  } else {
                                                    ui.add(s.data![index].name);
                                                  }
                                                },
                                                child: Container(
                                                    decoration: BoxDecoration(
                                                      color: Colors.white,
                                                      border: Border.all(
                                                          color: Colors.black),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              7),
                                                    ),
                                                    child: Padding(
                                                      padding:
                                                          const EdgeInsets.all(
                                                              4.0),
                                                      child: Center(
                                                          child: Text(s
                                                              .data![index]
                                                              .name)),
                                                    )),
                                              ),
                                            );
                                          }),
                                    ),
                                  );
                                }
                                return const SizedBox.shrink();
                              })
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Align(
                  alignment: Alignment.bottomCenter,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                        minimumSize:
                            Size(MediaQuery.of(context).size.width, 55),
                        backgroundColor: Colors.green),
                    child: Text(
                      "Submit".tr,
                      style: const TextStyle(fontSize: 20),
                    ),
                    onPressed: () {
                      widget.user.interests = ui;
                      _userRepo.updateInterests(widget.user);
                      Get.back();
                    },
                  )),
            ),
          ],
        ),
      ),
    );
  }
}
