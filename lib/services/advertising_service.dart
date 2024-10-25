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
    _loadAd();
    await _settingService.fetchAdSetting();
    if (_settingService.showAd()) {
      _loadingTimer = Timer(
          Duration(milliseconds: _settingService.getAdLoadingTimer()), () {
        _loadAd();
      });
    }
  }

  void _loadAd() {
    if (!kDebugMode) {
      loadOpenAppAd();
      loadNativeBannerAd();
    }
  }

  void loadOpenAppAd() async {
    try {
      AppOpenAd.load(
          adUnitId: await getOpenAppId(),
          request: const AdRequest(),
          adLoadCallback: AppOpenAdLoadCallback(
              onAdLoaded: (c) {
                appOpenAd = c;
                showAppOpenAd();
              },
              onAdFailedToLoad: (_) {
                _logger.e(_);
              }),
          orientation: AppOpenAd.orientationLandscapeRight);
    } catch (e) {
      _logger.e(e);
    }
  }

  void showAppOpenAd() {
    appOpenAd!.fullScreenContentCallback = FullScreenContentCallback(
      onAdShowedFullScreenContent: (ad) {
        // _isShowingAd = true;
        debugPrint('$ad onAdShowedFullScreenContent');
      },
      onAdFailedToShowFullScreenContent: (ad, error) {
        debugPrint('$ad onAdFailedToShowFullScreenContent: $error');
        // _isShowingAd = false;
        ad.dispose();
        appOpenAd = null;
      },
      onAdDismissedFullScreenContent: (ad) {
        debugPrint('$ad onAdDismissedFullScreenContent');
        ad.dispose();
        appOpenAd = null;
      },
    );

    appOpenAd?.show();
  }

  void loadNativeBannerAd() async {
    try {
      NativeAd(
          adUnitId: await getBannerId(),
          // factoryId: "fadasdwewewe",
          request: const AdRequest(),
          nativeTemplateStyle:
          NativeTemplateStyle(templateType: TemplateType.small),
          listener: NativeAdListener(onAdLoaded: (c) {
            print(".............");
          }, onAdFailedToLoad: (r, f) {
            print(";;;;;;;;;;;");
          })).load();
    } catch (e) {
      _logger.e(e);
    }
  }

  void close() {
    // .value = false;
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
