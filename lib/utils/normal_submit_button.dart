import 'package:flutter/material.dart';
import 'package:get/get.dart';

Widget normalSubmitButton(String text, Function onPressed) => Padding(
      padding: const EdgeInsets.all(8.0),
      child: Align(
          alignment: Alignment.bottomCenter,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
                minimumSize: Size(MediaQuery.of(Get.context!).size.width, 55),
                backgroundColor: Colors.green),
            onPressed:()=> onPressed(),
            child: Text(
              text.tr,
              style: const TextStyle(fontSize: 20),
            ),
          )),
    );
