import 'package:dog_datting_client/repo/user_repo.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:get/get.dart';

class AllTopicsPage extends StatefulWidget {
  final Function(List<String>) onSubmit;

  const AllTopicsPage({required this.onSubmit, super.key});

  @override
  State<AllTopicsPage> createState() => _AllTopicsPage();
}

class _AllTopicsPage extends State<AllTopicsPage> {
  final _userRepo = GetIt.I.get<UserRepo>();

  final _nameTextController = TextEditingController();
  final _searchController = TextEditingController();

  final _allTopics = <String>[].obs;
  final _filteredTopics = <String>[].obs;

  final _topic = "".obs;
  final _selected = <String>[].obs;

  @override
  void initState() {
    _searchController.addListener(() {
      var q = _searchController.text;
      _filteredTopics.clear();
      if (q.isEmpty) {
        _filteredTopics.addAll(_allTopics);
      } else {
        _filteredTopics.addAll(_allTopics.where((p) => p.contains(q)));
      }
    });
    _userRepo.fetchTopics();
    _userRepo.watchAllInterests().listen((event) {
      if (event != null) {
        _allTopics.clear();
        _filteredTopics.clear();
        _allTopics.addAll(event.map((e) => e.name));
        _filteredTopics.addAll(_allTopics);
      }
    });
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
        title: TextField(
          controller: _searchController,
          // style: const TextStyle(color: Colors.white),
          // cursorColor: Colors.white,
          decoration: InputDecoration(
            hintText: 'Search_in_topics'.tr,
            // hintStyle: TextStyle(color: Colors.white54),
            border: InputBorder.none,
          ),
          onChanged: (value) {
            // Perform search functionality here
          },
        ),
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
                      Obx(() => InputDecorator(
                            decoration: InputDecoration(
                              labelText: 'Topics'.tr,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10.0),
                              ),
                            ),
                            child: ConstrainedBox(
                              constraints: BoxConstraints(
                                minHeight: 40.0,
                                maxHeight:
                                    MediaQuery.of(context).size.height / 2,
                              ),
                              child: GridView.builder(
                                  gridDelegate:
                                      const SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: 2,
                                    childAspectRatio: 4,
                                  ),
                                  itemCount: _filteredTopics.length,
                                  itemBuilder: (context, index) {
                                    String topic = _filteredTopics[index];
                                    return Padding(
                                      padding: const EdgeInsets.all(5.0),
                                      child: Obx(() => Container(
                                          decoration: BoxDecoration(
                                            color: _selected.contains(topic)
                                                ? Get.theme.highlightColor
                                                : null,
                                            border:
                                                Border.all(color: Colors.black),
                                            borderRadius:
                                                BorderRadius.circular(7),
                                          ),
                                          child: Padding(
                                            padding: const EdgeInsets.all(4.0),
                                            child: Center(
                                                child: GestureDetector(
                                              behavior:
                                                  HitTestBehavior.translucent,
                                              onTap: () {
                                                if (_selected.contains(topic)) {
                                                  _selected.remove(topic);
                                                } else {
                                                  _selected.add(topic);
                                                }
                                              },
                                              child:
                                                  Text(_filteredTopics[index]),
                                            )),
                                          ))),
                                    );
                                  }),
                            ),
                          )),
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
                                      _selected.add(_topic.value);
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
                        minimumSize:
                            Size(MediaQuery.of(context).size.width, 55),
                        backgroundColor: Colors.green),
                    child: const Text(
                      "Add",
                      style: TextStyle(fontSize: 20),
                    ),
                    onPressed: () {
                      widget.onSubmit(_selected.value);
                      Get.back();
                    })),
          ),
        ],
      ),
    );
  }
}
