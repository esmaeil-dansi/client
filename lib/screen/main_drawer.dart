import 'package:dog_datting_client/screen/loding_page.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:dog_datting_client/screen/select_language_page.dart';
import 'package:dog_datting_client/utils/constance.dart';
import 'package:dog_datting_client/repo/account_repo.dart';
import 'package:dog_datting_client/screen/AdminRequestsPage.dart';
import 'package:dog_datting_client/screen/circle_avatar.dart';
import 'package:dog_datting_client/screen/advertisment/advertisement_setting.dart';
import 'package:dog_datting_client/screen/login_page.dart';
import 'package:dog_datting_client/screen/profile/profile_page.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_it/get_it.dart';
import 'package:lottie/lottie.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:settings_ui/settings_ui.dart';

import 'give_feedback_page.dart';

class MainDrawer extends StatefulWidget {
  const MainDrawer({super.key});

  @override
  State<MainDrawer> createState() => _MainDrawerState();
}

class _MainDrawerState extends State<MainDrawer> {
  final _accountRepo = GetIt.I.get<AccountRepo>();

  final _notification = true.obs;
  final _isDarkMode = Get.isDarkMode.obs;
  late SharedPreferences _sharedPreferences;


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
    return Scaffold(
      appBar: AppBar(
        title: Text("my_account".tr),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            children: [
              const SizedBox(
                height: 3,
              ),
              Avatar(
                _accountRepo.currentUserId,
                r: 40,
              ),
              const SizedBox(
                height: 20,
              ),
              Center(
                child: ElevatedButton(
                    onPressed: () {
                      Get.to(() => ProfilePage(
                          userId: _accountRepo.currentUserId, name: ""));
                    },
                    child: Text("Open_Profile".tr)),
              ),
            ],
          ),
          Center(
            child: Column(
              children: [
                Lottie.asset('assets/wellcom.json',
                    width: 60, height: 60, repeat: true),
                Text("${"Version".tr}$VERSION")
              ],
            ),
          ),
          Expanded(
              child: Obx(
            () => SettingsList(
              // platform: DevicePlatform.android,
              sections: [
                if (_accountRepo.isAdmin)
                  SettingsSection(
                    margin:
                        const EdgeInsetsDirectional.symmetric(horizontal: 10),
                    title: Text('Admin'.tr),
                    tiles: <SettingsTile>[
                      SettingsTile.navigation(
                        onPressed: (_) {
                          Get.to(() => const AdvertisementSetting());
                        },
                        leading: const Icon(
                          Icons.settings,
                        ),
                        title: Text(
                          'Advertisement'.tr,
                          style: const TextStyle(fontSize: 15),
                        ),
                        // value: Text('English'),
                      ),
                      SettingsTile.navigation(
                        onPressed: (_) {
                          Get.to(() => const AdminRequestsPage());
                        },
                        leading: const Icon(
                          Icons.request_quote_outlined,
                        ),
                        title: Text(
                          'Admin_Requests'.tr,
                          style: const TextStyle(fontSize: 15),
                        ),
                        // value: Text('English'),
                      ),
                    ],
                  ),
                SettingsSection(
                  margin: const EdgeInsetsDirectional.symmetric(horizontal: 10),
                  title: Text("setting".tr),
                  tiles: [
                    SettingsTile.switchTile(
                      onToggle: (value) {
                        _notification.value = value;
                        _sharedPreferences.setBool("notification", value);
                      },
                      initialValue: _notification.value,
                      leading: const Icon(Icons.notifications),
                      title: Text(
                        'Notification'.tr,
                        style: const TextStyle(
                          fontSize: 15,
                        ),
                      ),
                    ),
                    SettingsTile.switchTile(
                        onToggle: (value) async {
                          if (value) {
                            Get.changeThemeMode(ThemeMode.dark);
                            _sharedPreferences.setBool("darkTheme", true);
                          } else {
                            Get.changeThemeMode(ThemeMode.light);
                            _sharedPreferences.setBool("darkTheme", false);
                          }
                          _isDarkMode.value = !_isDarkMode.value;

                          Get.to(() => LoadingPage(
                                showLoading: false,
                              ));
                        },
                        initialValue: _isDarkMode.value,
                        leading: const Icon(Icons.dark_mode),
                        title: Text(
                          'Dark_mode'.tr,
                          style: const TextStyle(
                            fontSize: 15,
                          ),
                        )),
                    SettingsTile.navigation(
                      onPressed: (_) {
                        Get.to(() => SelectLanguagePage());
                      },
                      leading: const Icon(
                        Icons.language,
                      ),
                      title: Text(
                        'Language'.tr,
                        style: const TextStyle(fontSize: 15),
                      ),
                      // value: Text('English'),
                    ),
                  ],
                ),
                SettingsSection(
                    margin: const EdgeInsetsDirectional.symmetric(
                        horizontal: 10, vertical: 10),
                    tiles: [
                      SettingsTile.navigation(
                        onPressed: (_) async {
                          Get.to(() => GiveFeedBackPage(),
                              transition: Transition.leftToRight);
                        },
                        leading: const Icon(
                          Icons.feedback,
                        ),
                        title: Text(
                          'give_feedback'.tr,
                          style: const TextStyle(fontSize: 15),
                        ),
                      ),
                      // SettingsTile.navigation(
                      //   onPressed: (_) async {},
                      //   leading: const Icon(
                      //     Icons.star_rate_outlined,
                      //   ),
                      //   title: Text(
                      //     'rate_this_app'.tr,
                      //     style: const TextStyle(fontSize: 15),
                      //   ),
                      // ),
                    ]),
                SettingsSection(tiles: [
                  SettingsTile.navigation(
                    onPressed: (_) async {
                      await launchUrl(Uri.parse(TERMS_ADDRESS));
                    },
                    leading: const Icon(
                      Icons.checklist_rtl_outlined,
                    ),
                    title: Text(
                      'terms_of_use'.tr,
                      style: const TextStyle(fontSize: 15),
                    ),

                  ),
                  SettingsTile.navigation(
                    onPressed: (_) async {
                      await launchUrl(Uri.parse(PRIVACY_ADDRESS));
                    },
                    leading: const Icon(
                      Icons.local_police_sharp,
                    ),
                    title: Text(
                      'privacy_policy'.tr,
                      style: const TextStyle(fontSize: 15),
                    ),
                    // value: Text('English'),
                  ),
                ]),
                SettingsSection(tiles: [
                  SettingsTile.navigation(
                    onPressed: (_) async {
                      await _accountRepo.logout();
                      Get.offAll(() => const LoginPage());
                    },
                    leading: const Icon(
                      Icons.logout,
                    ),
                    title: Text(
                      'Logout'.tr,
                      style: const TextStyle(fontSize: 15),
                    ),
                    // value: Text('English'),
                  ),
                ])
              ],
            ),
          )),
        ],
      ),
    );
  }
}
