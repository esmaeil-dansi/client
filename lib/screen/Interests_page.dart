import 'package:dog_datting_client/db/User.dart';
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

  final _nameTextController = TextEditingController();

  final _topic = "".obs;

  @override
  void initState() {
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
      body: Stack(
        children: [
          SingleChildScrollView(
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
                            child: widget.user.interests != null &&
                                    widget.user.interests!.isNotEmpty
                                ? GridView.builder(
                                    gridDelegate:
                                        const SliverGridDelegateWithFixedCrossAxisCount(
                                      crossAxisCount: 2,
                                      childAspectRatio: 4,
                                    ),
                                    itemCount: widget.user.interests?.length,
                                    itemBuilder: (c, index) {
                                      return Padding(
                                        padding: const EdgeInsets.only(left: 2),
                                        child: TextButton(
                                          onPressed: () {
                                            setState(() {
                                              String text =
                                                  widget.user.interests![index];
                                              widget.user.interests!
                                                  .remove(text);
                                              _userRepo
                                                  .updateInterests(widget.user);
                                            });
                                          },
                                          child: Padding(
                                            padding: const EdgeInsets.all(4.0),
                                            child: Container(
                                              decoration: BoxDecoration(
                                                color: Colors.white,
                                                border: Border.all(
                                                    color: Colors.black),
                                                borderRadius:
                                                    BorderRadius.circular(7),
                                              ),
                                              child: Padding(
                                                padding:
                                                    const EdgeInsets.all(3.0),
                                                child: Row(
                                                  // crossAxisAlignment:
                                                  //     CrossAxisAlignment.start,
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    SizedBox(
                                                      width: 110,
                                                      child: Text(
                                                        widget.user
                                                            .interests![index],
                                                        overflow: TextOverflow
                                                            .ellipsis,
                                                        style: const TextStyle(
                                                            fontSize: 14),
                                                      ),
                                                    ),
                                                    GestureDetector(
                                                        onTap: () {
                                                          setState(() {
                                                            String text = widget
                                                                    .user
                                                                    .interests![
                                                                index];
                                                            widget
                                                                .user.interests!
                                                                .remove(text);
                                                            _userRepo
                                                                .updateInterests(
                                                                    widget
                                                                        .user);
                                                          });
                                                        },
                                                        child: const Icon(
                                                            Icons.close))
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
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      Obx(() => _topic.value.isNotEmpty
                          ? Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                TextButton(
                                    onPressed: () async {
                                      await _userRepo.createTopic(
                                          _nameTextController.value.text);
                                      _nameTextController.clear();
                                    },
                                    child: Container(
                                        height: 40,
                                        decoration: BoxDecoration(
                                          color: Colors.white,
                                          border:
                                              Border.all(color: Colors.black),
                                          borderRadius:
                                              BorderRadius.circular(7),
                                        ),
                                        child: Padding(
                                          padding: const EdgeInsets.all(8.0),
                                          child:
                                              Text("+${"create_new_topic".tr}"),
                                        ))),
                              ],
                            )
                          : const SizedBox(
                              height: 40,
                            )),
                      const SizedBox(
                        height: 10,
                      ),
                      SizedBox(
                        height: 80,
                        child: TextFormField(
                          controller: _nameTextController,
                          maxLines: 1,
                          minLines: 1,
                          maxLength: 20,
                          decoration: InputDecoration(
                            hintText: "Add_topic".tr,
                            suffix: Obx(() => _topic.value.isNotEmpty
                                ? GestureDetector(
                                    onTap: () {
                                      setState(() {
                                        if (widget.user.interests != null) {
                                          widget.user.interests
                                              ?.add(_topic.value);
                                        } else {
                                          widget.user.interests = [
                                            _topic.value
                                          ];
                                        }
                                        _userRepo.updateInterests(widget.user);
                                      });
                                      _nameTextController.clear();
                                    },
                                    child:
                                        const Icon(CupertinoIcons.add_circled))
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
                                    borderRadius: BorderRadius.circular(10.0),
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
                                          padding: const EdgeInsets.all(5.0),
                                          child: Container(
                                              decoration: BoxDecoration(
                                                color: Colors.white,
                                                border: Border.all(
                                                    color: Colors.black),
                                                borderRadius:
                                                    BorderRadius.circular(7),
                                              ),
                                              child: Padding(
                                                padding:
                                                    const EdgeInsets.all(4.0),
                                                child: Center(
                                                    child: GestureDetector(
                                                  behavior: HitTestBehavior
                                                      .translucent,
                                                  onTap: () {
                                                    setState(() {
                                                      if (widget
                                                              .user.interests !=
                                                          null) {
                                                        widget.user.interests
                                                            ?.add(s.data![index]
                                                                .name);
                                                      } else {
                                                        widget.user.interests =
                                                            [
                                                          s.data![index].name
                                                        ];
                                                      }
                                                      _userRepo.updateInterests(
                                                          widget.user);
                                                    });
                                                  },
                                                  child:
                                                      Text(s.data![index].name),
                                                )),
                                              )),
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
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Align(
                alignment: Alignment.bottomCenter,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                      minimumSize: Size(MediaQuery.of(context).size.width, 55),
                      backgroundColor: Colors.green),
                  child: Text(
                    "Submit".tr,
                    style: TextStyle(fontSize: 20),
                  ),
                  onPressed: () {
                    Get.back();
                  },
                )),
          ),
        ],
      ),
    );
  }
}
