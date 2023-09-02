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
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:rxdart/rxdart.dart';
import 'package:file_picker/file_picker.dart';
import 'package:fluttertoast/fluttertoast.dart';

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
  final _nameController = TextEditingController();
  Coords? coords;

  PostType postType = PostType.SALE;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(_i18n.get("new doctor")),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async{
          _startUploadPost.add(true);
          Doctor doctor = Doctor(
              rate: 0,
              location:
              Location(lat: coords!.lat, lon: coords!.lon),
              description: _textController.text,
              ownerId: _accountRepo.currentUserId,
              avatarInfo: _selectedFilePaths.value,
              name: _nameController.text);
          var res = await _doctorService.postNewDoctor(doctor);
          _startUploadPost.add(false);
          if (res != null) {
            _doctorDao.save(res);
            Navigator.pop(context);
          } else {
            Fluttertoast.showToast(
                msg: "error ! please try later",
                toastLength: Toast.LENGTH_SHORT,
                gravity: ToastGravity.CENTER,
                timeInSecForIosWeb: 1,
                backgroundColor: Colors.blueAccent,
                textColor: Colors.red,
                fontSize: 16.0);
          }

        },
        child: StreamBuilder<bool>(
            stream: _startUploadPost,
            builder: (context, snapshot) {
              if (snapshot.hasData && snapshot.data != null && snapshot.data!) {
                return const Center(
                  child: CircularProgressIndicator(),
                );
              }
              return Text(
                _i18n.get("Submit"),
                style: const TextStyle(fontSize: 14),
              );
            }),
      ),
      body: Column(
        // mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Padding(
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
                                  FilePickerResult? result = await FilePicker
                                      .platform
                                      .pickFiles(allowMultiple: false);
                                  if (result != null &&
                                      result.files.isNotEmpty) {
                                    _selectedFilePaths
                                        .add(result.files.first.path!);
                                  }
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
                Row(
                  children: [
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: TextField(
                          controller: _nameController,
                          decoration: InputDecoration(
                            labelText: "name",
                            border: OutlineInputBorder(
                              borderSide: const BorderSide(
                                  width: 3, color: Colors.red),
                              //<-- SEE HERE
                              borderRadius: BorderRadius.circular(20.0),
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
                              borderRadius: BorderRadius.circular(20.0),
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
                              borderRadius: BorderRadius.circular(20.0),
                            ),
                          ),
                          onTap: () {
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (c) => StateSelectionPage(
                                          onSelected: (_) {
                                            coords = _.coords;
                                            _locationController.text =
                                                "${_.state}-${_.name}";
                                          },
                                        )));
                          },
                        ),
                      ),
                    ),
                  ],
                )
              ],
            ),
          ),
          // Align(
          //   alignment: Alignment.bottomCenter,
          //   child: Padding(
          //     padding: const EdgeInsets.only(bottom: 10),
          //     child: SizedBox(
          //       width: double.infinity,
          //       height: 40,
          //       child: ElevatedButton(
          //           style: ElevatedButton.styleFrom(
          //               backgroundColor: Colors.green),
          //           onPressed: () async {
          //             _startUploadPost.add(true);
          //             Doctor doctor = Doctor(
          //                 rate: 0,
          //                 location:
          //                     Location(lat: coords!.lat, lon: coords!.lon),
          //                 description: _textController.text,
          //                 ownerId: _accountRepo.currentUserId,
          //                 avatarInfo: _selectedFilePaths.value,
          //                 name: _nameController.text);
          //             var res = await _doctorService.postNewDoctor(doctor);
          //             _startUploadPost.add(false);
          //             if (res != null) {
          //               _doctorDao.save(res);
          //               Navigator.pop(context);
          //             } else {
          //               Fluttertoast.showToast(
          //                   msg: "error ! please try later",
          //                   toastLength: Toast.LENGTH_SHORT,
          //                   gravity: ToastGravity.CENTER,
          //                   timeInSecForIosWeb: 1,
          //                   backgroundColor: Colors.blueAccent,
          //                   textColor: Colors.red,
          //                   fontSize: 16.0);
          //             }
          //           },
          //           child: StreamBuilder<bool>(
          //               stream: _startUploadPost,
          //               builder: (context, snapshot) {
          //                 if (snapshot.hasData &&
          //                     snapshot.data != null &&
          //                     snapshot.data!) {
          //                   return const Center(
          //                     child: CircularProgressIndicator(),
          //                   );
          //                 }
          //                 return Text(
          //                   _i18n.get("Submit"),
          //                   style: const TextStyle(fontSize: 18),
          //                 );
          //               })),
          //     ),
          //   ),
          // )
        ],
      ),
    );
  }
}
