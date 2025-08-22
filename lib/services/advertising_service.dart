import 'dart:async';

import 'package:dog_datting_client/services/setting_service.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:get_it/get_it.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:logger/logger.dart';

class AdvertisingService {
  final _settingService = GetIt.I.get<SettingService>();
  final _logger = Logger();
  NativeAd? nativeAd;

  AppOpenAd? appOpenAd;
  Rx<bool> nativeBannerAdLoaded = false.obs;

  Timer? _loadingTimer;

  Future<void> init() async {
    await _settingService.fetchAdSetting();
    if (_settingService.showAd()) {
      _loadingTimer = Timer(
          Duration(milliseconds: _settingService.getAdLoadingTimer()), () {
        _loadAd();
      });
    }
  }

  void _loadAd() {
    print("load advertising");
    loadOpenAppAd();
    Future.delayed(const Duration(seconds: 20), () {
      loadNativeBannerAd();
    });
  }

  void loadOpenAppAd() async {
    try {
      AppOpenAd.load(
          adUnitId: await getOpenAppId(),
          request: const AdRequest(),
          adLoadCallback: AppOpenAdLoadCallback(onAdLoaded: (c) {
            appOpenAd = c;
            appOpenAd?.show();
            showAppOpenAd();
          }, onAdFailedToLoad: (_) {
            print(_.message);
          }),
          orientation: AppOpenAd.orientationPortrait);
    } catch (e) {
      _logger.e(e);
    }
  }

  void showAppOpenAd() {
    appOpenAd!.fullScreenContentCallback = FullScreenContentCallback(
      onAdShowedFullScreenContent: (ad) {
        // ad.show();
        // _isShowingAd = true;
        print('$ad onAdShowedFullScreenContent');
      },
      onAdFailedToShowFullScreenContent: (ad, error) {
        print('$ad onAdFailedToShowFullScreenContent: $error');
        // _isShowingAd = false;
        ad.dispose();
        appOpenAd = null;
      },
      onAdDismissedFullScreenContent: (ad) {
        print('$ad onAdDismissedFullScreenContent');
        ad.dispose();
        appOpenAd = null;
      },
    );
    // appOpenAd?.show();
  }

  void loadNativeBannerAd() async {
    try {
      nativeAd = NativeAd(
          adUnitId: await getBannerId(),
          // factoryId: "fadasdwewewe",
          request: const AdRequest(),
          nativeTemplateStyle:
              NativeTemplateStyle(templateType: TemplateType.small),
          listener: NativeAdListener(onAdLoaded: (c) {
            nativeBannerAdLoaded.value = true;
            print("native banner onAdLoaded");
          }, onAdFailedToLoad: (r, f) {
            print(r.responseInfo?.adapterResponses);
            print(f.message);
          }));
      nativeAd?.load();
    } catch (e) {
      _logger.e(e);
    }
  }

  void close() {
    nativeAd?.dispose();
    nativeBannerAdLoaded.value = false;
    nativeAd = null;
    dispose();
  }

  void dispose() {
    _loadingTimer?.cancel();
    // bannerAd?.dispose();
  }

  Future<String> getOpenAppId() async {
    return (await _settingService.getOpenAppId());
  }

  Future<String> getBannerId() async {
    return (await _settingService.getBannerId());
  }
}
