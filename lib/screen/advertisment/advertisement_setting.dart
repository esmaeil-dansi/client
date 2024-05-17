import 'package:dog_datting_client/dao/SettingDao.dart';
import 'package:dog_datting_client/db/Settings.dart';
import 'package:dog_datting_client/repo/account_repo.dart';
import 'package:dog_datting_client/services/advertising_service.dart';
import 'package:dog_datting_client/services/setting_service.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_it/get_it.dart';

class AdvertisementSetting extends StatefulWidget {
  const AdvertisementSetting({super.key});

  @override
  State<AdvertisementSetting> createState() => _AdvertisementSettingState();
}

class _AdvertisementSettingState extends State<AdvertisementSetting> {
  final _settingDao = GetIt.I.get<SettingDao>();
  final _settingService = GetIt.I.get<SettingService>();

  final _openAppTextController = TextEditingController();
  final _bannerTextController = TextEditingController();
  final _accountRepo = GetIt.I.get<AccountRepo>();

  final _adService = GetIt.I.get<AdvertisingService>();

  final TextEditingController _timer = TextEditingController(text: "10");
  var _delay = 10;
  var _showAd = true;

  _init() async {
    _openAppTextController.text = await _adService.getOpenAppId();
    _bannerTextController.text = await _adService.getBannerId();
  }

  @override
  void initState() {
    _init();
    _settingDao.get().then((value) {
      if (value != null) {
        _delay = value.adLoadingTimer;
        _showAd = value.showAd;
        _timer.text = _delay.toString();
      }
    });

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("advertisement_setting".tr),
      ),
      body: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.only(
                top: 10, left: 20, right: 20, bottom: 100),
            child: SingleChildScrollView(
              child: Center(
                child: Column(
                  children: [
                    const SizedBox(
                      height: 20,
                    ),
                    TextFormField(
                      controller: _openAppTextController,
                      keyboardType: TextInputType.text,
                      decoration: InputDecoration(
                        labelText: "openApp Id".tr,
                        border: OutlineInputBorder(
                          borderSide:
                              const BorderSide(width: 3, color: Colors.red),
                          //<-- SEE HERE
                          borderRadius: BorderRadius.circular(5.0),
                        ),
                        // prefixIcon: const Icon(Icons.),
                      ),
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    TextFormField(
                      controller: _bannerTextController,
                      keyboardType: TextInputType.text,
                      decoration: InputDecoration(
                        labelText: "Banner Id".tr,
                        border: OutlineInputBorder(
                          borderSide:
                              const BorderSide(width: 3, color: Colors.red),
                          //<-- SEE HERE
                          borderRadius: BorderRadius.circular(5.0),
                        ),
                        // prefixIcon: const Icon(Icons.),
                      ),
                    ),
                    const SizedBox(
                      height: 60,
                    ),
                    SizedBox(
                      width: MediaQuery.of(context).size.width / 2,
                      child: TextField(
                        maxLines: 1,
                        textAlign: TextAlign.center,
                        readOnly: true,
                        controller: _timer,
                        decoration: InputDecoration(
                            labelText: "ad_display_delay".tr,
                            // suffixIcon: const Icon(Icons.arrow_drop_down),
                            border: OutlineInputBorder(
                              borderSide:
                                  const BorderSide(width: 3, color: Colors.red),
                              //<-- SEE HERE
                              borderRadius: BorderRadius.circular(13.0),
                            ),
                            prefixIcon: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: IconButton(
                                icon: const Icon(CupertinoIcons.minus_circle),
                                onPressed: () {
                                  if (_delay > 1) {
                                    _delay--;
                                    _timer.text = _delay.toString();
                                  }
                                },
                              ),
                            ),
                            suffixIcon: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: IconButton(
                                icon: const Icon(CupertinoIcons.add_circled),
                                onPressed: () {
                                  if (_delay < 58) {
                                    _delay++;
                                    _timer.text = _delay.toString();
                                  }
                                },
                              ),
                            )),
                      ),
                    ),
                    const SizedBox(
                      height: 40,
                    ),
                    SizedBox(
                      // height: 60,
                      width: 200,
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Card(
                          color: Get.theme.colorScheme.primary,
                          margin: const EdgeInsets.only(
                              left: 1, right: 1, bottom: 1),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(5)),
                          child: ListTile(
                            title: Text(
                              'show_ads'.tr,
                              style: const TextStyle(
                                fontSize: 15,
                              ),
                            ),
                            trailing: CupertinoSwitch(
                              activeColor: Get.theme.indicatorColor,
                              trackColor: Get.theme.highlightColor,
                              value: _showAd,
                              onChanged: (value) async {
                                _showAd = value;
                                setState(() {});
                              },
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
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
                      backgroundColor: Colors.green),
                  child: Text(
                    "submit".tr,
                    style: const TextStyle(fontSize: 20),
                  ),
                  onPressed: () async {
                    Settings settings = Settings(
                        showAd: _showAd,
                        adLoadingTimer: _delay,
                        bannerId: _bannerTextController.text,
                        openAppId: _openAppTextController.text);
                    if (await _settingService.updateAdSetting(settings)) {
                      _settingDao.save(
                          showAd: settings.showAd,
                          adLoadingTimer: settings.adLoadingTimer);
                      Get.back();
                    }
                  },
                )),
          ),
        ],
      ),
    );
  }
}
