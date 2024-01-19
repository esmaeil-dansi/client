import 'package:dog_datting_client/repo/user_repo.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_it/get_it.dart';

class AboutMePage extends StatelessWidget {
  final String text;
  final _descTextController = TextEditingController();
  final _userRepo = GetIt.I.get<UserRepo>();

  AboutMePage({required this.text, super.key});

  @override
  Widget build(BuildContext context) {
    _descTextController.text = text;
    return Scaffold(
      appBar: AppBar(
        // flexibleSpace: Container(
        //   decoration:  BoxDecoration(
        //     gradient: LinearGradient(
        //       begin: FractionalOffset(0.0, 0.0),
        //       end: FractionalOffset(1.0, 1.0),
        //       colors: <Color>[
        //         Colors.deepPurple.shade400,
        //         Colors.blue,
        //       ],
        //       stops: <double>[0.0, 1.0],
        //       tileMode: TileMode.decal,
        //     ),
        //   ),
        // ),
        title: Text("About_me".tr),
      ),
      body: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 8, right: 8, top: 40),
            child: TextField(
              controller: _descTextController,
              maxLines: 4,
              minLines: 4,
              decoration: InputDecoration(
                labelText: "description".tr,
                border: OutlineInputBorder(
                  borderSide: const BorderSide(width: 3, color: Colors.red),
                  //<-- SEE HERE
                  borderRadius: BorderRadius.circular(5.0),
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Align(
              alignment: Alignment.bottomCenter,
              child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    minimumSize: Size(MediaQuery.of(context).size.width, 55),
                    // backgroundColor: Colors.green
                  ),
                  child: Text(
                    "ok".tr,
                    style: const TextStyle(fontSize: 20),
                  ),
                  onPressed: () {
                    _userRepo.updateMyInfo(_descTextController.text);
                    Get.back();
                  }),
            ),
          )
        ],
      ),
    );
  }
}
