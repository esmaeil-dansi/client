import 'package:dog_datting_client/db/User.dart';
import 'package:dog_datting_client/repo/UserRepo.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:get/get.dart';

class InterestsPage extends StatefulWidget {
  final User user;

  InterestsPage({required this.user, super.key});

  @override
  State<InterestsPage> createState() => _InterestsPageState();
}

class _InterestsPageState extends State<InterestsPage> {
  final _userRepo = GetIt.I.get<UserRepo>();

  final _nameTextController = TextEditingController();

  final _topic = "".obs;

  @override
  void initState() {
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
        title: const Text("My interests"),
      ),
      body: Stack(
        children: [
          SingleChildScrollView(child: Column(children: [
            Padding(
              padding: const EdgeInsets.only(left: 8,right: 8,bottom: 50,top: 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: InputDecorator(
                      decoration: InputDecoration(
                        labelText: 'My interests',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10.0),
                        ),
                      ),
                      child: LimitedBox(
                        maxHeight: 150,
                        child: ListView.builder(
                          itemCount: widget.user.interests?.length ?? 0,
                          itemBuilder: (c, index) {
                            return Container(
                              height: 40,
                              child: Padding(
                                padding: const EdgeInsets.only(left: 5),
                                child: TextButton(
                                  onPressed: () {
                                    setState(() {
                                      String text = widget.user.interests![index];
                                      widget.user.interests!.remove(text);
                                      _userRepo.saveUser(widget.user);
                                    });
                                  },
                                  child: Row(
                                    crossAxisAlignment: CrossAxisAlignment.center,
                                    children: [
                                      Text(
                                        widget.user.interests![index],
                                        style: const TextStyle(fontSize: 14),
                                      ),
                                      IconButton(
                                          onPressed: () {
                                            setState(() {
                                              String text =
                                              widget.user.interests![index];
                                              widget.user.interests!.remove(text);
                                              _userRepo.saveUser(widget.user);
                                            });
                                          },
                                          icon: const Icon(Icons.close))
                                    ],
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 30,
                  ),
                  SizedBox(
                    height: 80,
                    child: TextFormField(
                      controller: _nameTextController,
                      maxLines: 1,
                      minLines: 1,
                      maxLength: 20,
                      decoration: InputDecoration(
                        hintText: "Add topic",
                        border: OutlineInputBorder(
                          borderSide:
                          const BorderSide(width: 3, color: Colors.black12),
                          borderRadius: BorderRadius.circular(5.0),
                        ),
                      ),
                    ),
                  ),
                  Obx(() => _topic.isNotEmpty
                      ? Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            if (widget.user.interests != null) {
                              widget.user.interests?.add(_topic.value);
                            } else {
                              widget.user.interests = [_topic.value];
                            }
                            _userRepo.saveUser(widget.user);
                          });
                          _nameTextController.clear();
                        },
                        child: Container(
                            decoration: BoxDecoration(
                              color: Colors.white,
                              border: Border.all(color: Colors.black),
                              borderRadius: BorderRadius.circular(7),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Text(_nameTextController.value.text),
                            )),
                      ),
                      TextButton(
                          onPressed: () {
                            _userRepo.saveInterests(
                                _nameTextController.value.text);
                            _nameTextController.clear();
                          },
                          child: const Text("+ create new topic"))
                    ],
                  )
                      : const SizedBox.shrink()),
                  SizedBox(height: 50,),
                ],
              ),
            ),
          ],),),

          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Align(
                alignment: Alignment.bottomCenter,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                      minimumSize: Size(MediaQuery.of(context).size.width, 55),
                      backgroundColor: Colors.green),
                  child: const Text(
                    "submit",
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
