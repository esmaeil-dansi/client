import 'dart:io';

import 'package:dog_datting_client/dao/DoctorDao.dart';
import 'package:dog_datting_client/db/Doctor.dart';
import 'package:dog_datting_client/db/Location.dart';
import 'package:dog_datting_client/db/PostType.dart';
import 'package:dog_datting_client/models/GermanCity.dart';
import 'package:dog_datting_client/repo/AccountRepo.dart';
import 'package:dog_datting_client/repo/I18N.dart';
import 'package:dog_datting_client/screen/stateSelectionPage.dart';
import 'package:dog_datting_client/services/doctorService.dart';
import 'package:dog_datting_client/utils/selecImageButtomSheet.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:rxdart/rxdart.dart';
import 'package:get/get.dart';

class NewDoctorPage extends StatefulWidget {
  const NewDoctorPage({super.key});

  @override
  State<NewDoctorPage> createState() => _NewDoctorPageState();
}

class _NewDoctorPageState extends State<NewDoctorPage> {
  final BehaviorSubject<String> _selectedFilePaths = BehaviorSubject.seeded("");
  final BehaviorSubject<bool> _startUploadPost = BehaviorSubject.seeded(false);
  final _i18n = GetIt.I.get<I18N>();

  final _accountRepo = GetIt.I.get<AccountRepo>();
  final _doctorService = GetIt.I.get<DoctorService>();
  final _doctorDao = GetIt.I.get<DoctorDao>();
  final TextEditingController _locationController = TextEditingController();
  final _textController = TextEditingController();
  Coords? coords;

  PostType postType = PostType.SALE;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_i18n.get("New doctor")),
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.only(top: 10),
              child: Column(
                children: [
                  Center(
                    child: StreamBuilder<String?>(
                        stream: _selectedFilePaths,
                        builder: (context, snapshot) {
                          if (snapshot.hasData &&
                              snapshot.data!.isNotEmpty &&
                              snapshot.data != null) {
                            return CircleAvatar(
                              maxRadius: 65,
                              backgroundImage:
                                  Image.file(File(snapshot.data!)).image,
                            );
                          } else {
                            return CircleAvatar(
                              maxRadius: 65,
                              backgroundColor: Colors.blueGrey,
                              child: Center(
                                child: IconButton(
                                  onPressed: () async {
                                    showSelectImageBottomSheet((p0) =>
                                        _selectedFilePaths.add(p0.first));
                                  },
                                  icon: const Icon(
                                    Icons.add_a_photo_outlined,
                                    size: 30,
                                  ),
                                ),
                              ),
                            );
                          }
                        }),
                  ),
                  const SizedBox(
                    height: 60,
                  ),
                  // Row(
                  //   children: [
                  //     Expanded(
                  //       child: Padding(
                  //         padding: const EdgeInsets.all(8.0),
                  //         child: TextField(
                  //           controller: _nameController,
                  //           decoration: InputDecoration(
                  //             labelText: "name",
                  //             border: OutlineInputBorder(
                  //               borderSide: const BorderSide(
                  //                   width: 3, color: Colors.red),
                  //               //<-- SEE HERE
                  //               borderRadius: BorderRadius.circular(5.0),
                  //             ),
                  //             // prefixIcon: const Icon(Icons.),
                  //           ),
                  //         ),
                  //       ),
                  //     ),
                  //   ],
                  // ),
                  Row(
                    children: [
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: TextField(
                            minLines: 2,
                            maxLines: 5,
                            maxLength: 500,
                            controller: _textController,
                            decoration: InputDecoration(
                              labelText: "description",
                              border: OutlineInputBorder(
                                borderSide: const BorderSide(
                                    width: 3, color: Colors.red),
                                //<-- SEE HERE
                                borderRadius: BorderRadius.circular(5.0),
                              ),
                              // prefixIcon: const Icon(Icons.),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.only(left: 8, right: 8),
                          child: TextFormField(
                            controller: _locationController,
                            readOnly: true,
                            focusNode: FocusNode(canRequestFocus: false),
                            decoration: InputDecoration(
                              hintText: "location",
                              suffixIcon: const Icon(Icons.arrow_drop_down),
                              border: OutlineInputBorder(
                                borderSide: const BorderSide(
                                    width: 3, color: Colors.red),
                                //<-- SEE HERE
                                borderRadius: BorderRadius.circular(5.0),
                              ),
                            ),
                            onTap: () {
                              Get.to(
                                  () => StateSelectionPage(
                                        onSelected: (_) {
                                          coords = _.coords;
                                          _locationController.text =
                                              "${_.state}-${_.name}";
                                        },
                                      ),
                                  transition: Transition.size);
                            },
                          ),
                        ),
                      ),
                    ],
                  )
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
                    child: const Text(
                      "submit",
                      style: TextStyle(fontSize: 20),
                    ),
                    onPressed: () async {
                      var name = await _accountRepo.getUsername();
                      Doctor doctor = Doctor(
                          rate: 0,
                          location:
                              Location(lat: coords!.lat, lon: coords!.lon),
                          description: _textController.text,
                          ownerId: _accountRepo.currentUserId,
                          avatarInfo: _selectedFilePaths.value,
                          name: name);
                      var res = await _doctorService.postNewDoctor(doctor);
                      _startUploadPost.add(false);
                      if (res != null) {
                        _doctorDao.save(res);
                        Get.back();
                      }
                    })),
          ),
        ],
      ),
    );
  }
}
