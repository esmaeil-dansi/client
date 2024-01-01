import 'package:dog_datting_client/utils/constance.dart';
import 'package:dog_datting_client/repo/account_repo.dart';
import 'package:dog_datting_client/screen/AdminRequestsPage.dart';
import 'package:dog_datting_client/screen/CircleAvatar.dart';
import 'package:dog_datting_client/screen/advertisment/advertisement_setting.dart';
import 'package:dog_datting_client/screen/loginPage.dart';
import 'package:dog_datting_client/screen/profile/ProfilePage.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_it/get_it.dart';
import 'package:lottie/lottie.dart';
import 'package:shared_preferences/shared_preferences.dart';

class MainDrawer extends StatefulWidget {
  GlobalKey<ScaffoldState> scaffoldKey;

  MainDrawer(this.scaffoldKey, {super.key});

  @override
  State<MainDrawer> createState() => _MainDrawerState();
}

class _MainDrawerState extends State<MainDrawer> {
  final _accountRepo = GetIt.I.get<AccountRepo>();

  final _notification = true.obs;
  late SharedPreferences _sharedPreferences;
  final _isDarkMode = Get.isDarkMode.obs;

  _initShared() async {
    _sharedPreferences = await SharedPreferences.getInstance();
    _notification.value = _sharedPreferences.getBool("notification") ?? true;
  }

  @override
  void initState() {
    _initShared();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: MediaQuery.of(context).size.width * 8 / 10,
      child: Drawer(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              DrawerHeader(
                padding: EdgeInsets.zero,
                // decoration: BoxDecoration(
                //   color: Colors.deepPurple,
                // ),
                child: SizedBox(
                  width: MediaQuery.of(context).size.width,
                  child: Column(
                    children: [
                      const SizedBox(
                        height: 10,
                      ),
                      Avatar(
                        _accountRepo.currentUserId,
                        r: 40,
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      FutureBuilder<String?>(
                          future: _accountRepo.getUsername(),
                          builder: (c, f) => Text(f.data ?? ""))
                    ],
                  ),
                ),
              ),
              Center(
                child: ElevatedButton(
                    onPressed: () {
                      Get.to(() => ProfilePage(
                          userId: _accountRepo.currentUserId, name: ""));
                    },
                    child: Text("Open_Profile".tr)),
              ),
              Center(
                child: Column(
                  children: [
                    Lottie.asset('assets/wellcom.json',
                        width: 70, height: 70, repeat: true),
                    Text("${"Version".tr}$VERSION")
                  ],
                ),
              ),
              if (_accountRepo.isAdmin)
                Padding(
                  padding: const EdgeInsets.only(bottom: 0),
                  child: Column(
                    // crossAxisAlignment: CrossAxisAlignment.end,
                    mainAxisAlignment: MainAxisAlignment.end,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Card(
                        color: Get.theme.primaryColor,
                        margin:
                            const EdgeInsets.only(left: 1, right: 1, bottom: 1),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30)),
                        child: GestureDetector(
                          onTap: () {
                            Get.to(() => const AdvertisementSetting());
                            widget.scaffoldKey.currentState?.openEndDrawer();
                          },
                          child: ListTile(
                              leading: const Icon(
                                Icons.settings,
                                // color: Colors.white,
                              ),
                              title: Text(
                                'Advertisement'.tr,
                                style: const TextStyle(fontSize: 15),
                              ),
                              trailing: const Icon(Icons.arrow_forward_ios)),
                        ),
                      ),
                      if (_accountRepo.isAdmin)
                        const SizedBox(
                          height: 20,
                        ),
                      if (_accountRepo.isAdmin)
                        Card(
                          color: Get.theme.primaryColor,
                          margin: const EdgeInsets.only(
                              left: 1, right: 1, bottom: 10),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30)),
                          child: GestureDetector(
                            onTap: () {
                              Get.to(() => const AdminRequestsPage());
                              widget.scaffoldKey.currentState?.openEndDrawer();
                            },
                            child: ListTile(
                                leading: const Icon(
                                  Icons.request_quote_outlined,
                                  // color: Colors.white,
                                ),
                                title: Text(
                                  'Admin_Requests'.tr,
                                  style: const TextStyle(fontSize: 15),
                                ),
                                trailing: const Icon(Icons.arrow_forward_ios)),
                          ),
                        ),
                      const SizedBox(
                        height: 10,
                      ),
                      Card(
                        color: Get.theme.primaryColor,
                        margin: const EdgeInsets.only(
                            left: 1, right: 1, bottom: 10),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30)),
                        child: ListTile(
                          leading: const Icon(
                            Icons.notifications_active,
                            // color: Colors.white,
                          ),
                          title: Text(
                            'Notification'.tr,
                            style: const TextStyle(
                              fontSize: 15,
                            ),
                          ),
                          trailing: Obx(
                            () => CupertinoSwitch(
                              activeColor: Get.theme.indicatorColor,
                              trackColor: Get.theme.highlightColor,
                              value: _notification.value,
                              onChanged: (value) {
                                _notification.value = value;
                                _sharedPreferences.setBool(
                                    "notification", value);
                              },
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      Card(
                        color: Get.theme.primaryColor,
                        margin: const EdgeInsets.only(
                            left: 1, right: 1, bottom: 10),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30)),
                        child: ListTile(
                          leading: const Icon(
                            Icons.dark_mode,
                            // color: Colors.black,
                          ),
                          title: Text(
                            'Dark_mode'.tr,
                            style: const TextStyle(
                              fontSize: 15,
                            ),
                          ),
                          trailing: Obx(() => CupertinoSwitch(
                                activeColor: Get.theme.indicatorColor,
                                trackColor: Get.theme.highlightColor,
                                value: _isDarkMode.value,
                                onChanged: (value) async {
                                  if (value) {
                                    Get.changeThemeMode(ThemeMode.dark);
                                    _sharedPreferences.setBool(
                                        "darkTheme", true);
                                  } else {
                                    Get.changeThemeMode(ThemeMode.light);
                                    _sharedPreferences.setBool(
                                        "darkTheme", false);
                                  }
                                  _isDarkMode.update((val) {
                                    _isDarkMode.value = !_isDarkMode.value;
                                  });
                                  setState(() {});
                                },
                              )),
                        ),
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      // Card(
                      //   color: Colors.white70,
                      //   margin:
                      //       const EdgeInsets.only(left: 1, right: 1, bottom: 10),
                      //   shape: RoundedRectangleBorder(
                      //       borderRadius: BorderRadius.circular(30)),
                      //   child: const ListTile(
                      //     leading: Icon(
                      //       Icons.add_reaction_sharp,
                      //       color: Colors.black54,
                      //     ),
                      //     title: Text(
                      //       'Invite a Friend',
                      //       style:
                      //           TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                      //     ),
                      //     trailing: Icon(
                      //       Icons.arrow_forward_ios_outlined,
                      //       color: Colors.black54,
                      //     ),
                      //   ),
                      // ),
                      // const SizedBox(
                      //   height: 10,
                      // ),
                      Card(
                          color: Get.theme.primaryColor,
                          margin: const EdgeInsets.only(
                              left: 1, right: 1, bottom: 10),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30)),
                          child: ListTile(
                            leading: const Icon(
                              Icons.language,
                              // color: Colors.white,
                            ),
                            title: Text(
                              'Language'.tr,
                              style: const TextStyle(fontSize: 15),
                            ),
                            trailing: DropdownButton<String>(
                              value: Get.locale!.languageCode == 'en'
                                  ? "English"
                                  : "Deutsch",
                              // icon: const Icon(Icons.arrow_downward),
                              elevation: 16,
                              // style: const TextStyle(color: Colors.deepPurple),
                              underline: Container(
                                height: 2,
                                // color: Colors.deepPurpleAccent,
                              ),
                              onChanged: (String? value) {
                                if (value != null) {
                                  if (value == "English") {
                                    var locale = const Locale('en', 'US');
                                    Get.updateLocale(locale);
                                    _sharedPreferences.setString(LOCALE, 'en');
                                  } else {
                                    var locale = const Locale('de');
                                    Get.updateLocale(locale);
                                    _sharedPreferences.setString(LOCALE, 'de');
                                  }
                                }
                              },
                              items: [
                                "English",
                                "Deutsch"
                              ].map<DropdownMenuItem<String>>((String value) {
                                return DropdownMenuItem<String>(
                                  value: value,
                                  child: Text(value),
                                );
                              }).toList(),
                            ),
                          )),
                      const SizedBox(
                        height: 10,
                      ),
                      Card(
                        color: Get.theme.primaryColor,
                        // color: Get.theme.colorScheme.onSecondaryContainer,
                        margin: const EdgeInsets.only(
                            left: 1, right: 1, bottom: 10),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30)),
                        child: ListTile(
                          leading: const Icon(
                            Icons.logout,
                            // color: Colors.black,
                          ),
                          onTap: () async {
                            await _accountRepo.delete();
                            Get.offAll(() => const LoginPage());
                          },
                          title: Text(
                            'Logout'.tr,
                            style: const TextStyle(
                              fontSize: 15,
                            ),
                          ),
                          // trailing: Icon(Icons.arrow_forward_ios_outlined),
                        ),
                      ),
                      const SizedBox(
                        height: 5,
                      ),
                      // Card(
                      //   color: Get.theme.primaryColor,
                      //   margin: const EdgeInsets.only(
                      //       left: 1, right: 1, bottom: 10),
                      //   shape: RoundedRectangleBorder(
                      //       borderRadius: BorderRadius.circular(30)),
                      //   child: ListTile(
                      //     leading: Icon(Icons.info),
                      //     onTap: () async {
                      //       // await _accountDao.delete();
                      //       // Navigator.of(context).push(MaterialPageRoute(
                      //       //     builder: (c) => const LoginPage()));
                      //     },
                      //     title: const Row(
                      //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      //       children: [
                      //         Text(
                      //           'Version',
                      //           style: TextStyle(
                      //             fontSize: 16,
                      //           ),
                      //         ),
                      //         Text("1.5")
                      //       ],
                      //     ),
                      //     // trailing: Icon(Icons.arrow_forward_ios_outlined),
                      //   ),
                      // ),
                      // SizedBox(
                      //   height: 10,
                      // ),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
