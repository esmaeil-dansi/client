import 'package:dog_datting_client/utils/constance.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SelectLanguagePage extends StatelessWidget {
  SelectLanguagePage({super.key});

  var locate = (Get.locale!.languageCode == 'en' ? "English" : "Deutsch").obs;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Language".tr),
      ),
      body: Center(
        child: Container(
          width: MediaQuery.of(context).size.width * 0.7,
          height: 130,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            border: Border.all(color: Colors.black),
            borderRadius: BorderRadius.circular(15),
          ),
          child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              // mainAxisSize: MainAxisSize.min,
              children: ["English", "Deutsch"]
                  .map((e) => getLocateWidget(e))
                  .toList()),
        ),
      ),
    );
  }

  Widget getLocateWidget(String value) => SizedBox(
        width: 180,
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: GestureDetector(
            behavior: HitTestBehavior.translucent,
            onTap: () async {
              locate.update((val) {
                locate.value = value;
              });

              var sharedPreferences = await SharedPreferences.getInstance();

              if (value == "English") {
                var locale = const Locale('en', 'US');
                Get.updateLocale(locale);
                sharedPreferences.setString(LOCALE, 'en');
              } else {
                var locale = const Locale('de');
                Get.updateLocale(locale);
                sharedPreferences.setString(LOCALE, 'de');
              }
              Get.back();
            },
            child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                mainAxisSize: MainAxisSize.max,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(value),
                  Obx(() => locate.value != value
                      ? const Icon(Icons.radio_button_off)
                      : const Icon(Icons.radio_button_on))
                ]),
          ),
        ),
      );
}
