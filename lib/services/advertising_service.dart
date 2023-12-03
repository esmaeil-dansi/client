import 'dart:async';

import 'package:dog_datting_client/repo/account_repo.dart';
import 'package:dog_datting_client/services/setting_service.dart';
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
    await _settingService.fetchAdSetting();
    if (_settingService.showAd()) {
      _loadingTimer =
          Timer(Duration(seconds: _settingService.getAdLoadingTimer()), () {
        _loadAd();
      });
    }
  }

  void _loadAd() {
    bannerAd = BannerAd(
      size: AdSize.largeBanner,
      adUnitId: _accountRepo.adUnitId,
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
