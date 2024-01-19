import 'dart:async';

import 'package:dog_datting_client/repo/account_repo.dart';
import 'package:dog_datting_client/services/setting_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:get_it/get_it.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:logger/logger.dart';

class AdvertisingService {
  final _accountRepo = GetIt.I.get<AccountRepo>();
  final _settingService = GetIt.I.get<SettingService>();
  final _logger = Logger();
  BannerAd? bannerAd;

  Rx<bool> bannerLoaded = false.obs;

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

  void _createInterstitialAd() {
    InterstitialAd.load(
        adUnitId: _accountRepo.adUnitId(),
        request: AdRequest(),
        adLoadCallback: InterstitialAdLoadCallback(
          onAdLoaded: (InterstitialAd ad) {
            print('$ad loaded');
          },
          onAdFailedToLoad: (LoadAdError error) {
            print('InterstitialAd failed to load: $error.');
          },
        ));
  }

  void _createRewardedAd() {
    RewardedAd.load(
        adUnitId: _accountRepo.adUnitId(),
        request: AdRequest(),
        rewardedAdLoadCallback: RewardedAdLoadCallback(
          onAdLoaded: (RewardedAd ad) {
            print('$ad loaded.');
          },
          onAdFailedToLoad: (LoadAdError error) {
            print('RewardedAd failed to load: $error');
          },
        ));
  }

  void _loadAd() {
    _createRewardedAd();
    _createInterstitialAd();
    bannerAd = BannerAd(
      size: AdSize.largeBanner,
      adUnitId: _accountRepo.adUnitId(),
      request: const AdRequest(),
      listener: BannerAdListener(
        onAdLoaded: (ad) {
          bannerLoaded.value = true;
        },
        onAdFailedToLoad: (ad, err) {
          _logger.e(err.message);
          ad.dispose();
        },
      ),
    );

    // Start loading.
    bannerAd?.load();
  }

  void close() {
    bannerLoaded.value = false;
    dispose();
  }

  void dispose() {
    _loadingTimer?.cancel();
    bannerAd?.dispose();
  }
}

