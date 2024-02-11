import 'package:flutter/material.dart';
import 'package:get/get.dart';

class GiveFeedBackPage extends StatelessWidget {
  final _feedback = "".obs;

  GiveFeedBackPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("give_feedback".tr),
      ),
      body: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 8, right: 8, top: 40),
            child: TextField(
              onChanged: (_) => _feedback.value = _,
              maxLines: 4,
              minLines: 2,
              decoration: InputDecoration(
                // helperText: "feedback_hint".tr,
                labelText: "feedback".tr,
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
              child: Obx(() => ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    minimumSize: Size(MediaQuery.of(context).size.width, 55),
                    // backgroundColor: Colors.green
                  ),
                  onPressed: _feedback.isNotEmpty
                      ? () {
                          Get.back();
                        }
                      : null,
                  child: Text(
                    "submit_feedback".tr,
                    style: const TextStyle(fontSize: 20),
                  ))),
            ),
          )
        ],
      ),
    );
  }
}
