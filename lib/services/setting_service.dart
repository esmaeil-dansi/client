import 'package:dog_datting_client/dao/SettingDao.dart';
import 'package:dog_datting_client/db/Settings.dart';
import 'package:dog_datting_client/repo/account_repo.dart';
import 'package:dog_datting_client/services/http_service.dart';
import 'package:get_it/get_it.dart';
import 'package:logger/logger.dart';

class SettingService {
  final _httpService = GetIt.I.get<HttpService>();
  final _settingDao = GetIt.I.get<SettingDao>();
  final _accountRepo = GetIt.I.get<AccountRepo>();
  final _logger = Logger();

  var _adLoadingTimer = 10;
  var _showAd = true;

  bool showAd() => _showAd;

  int getAdLoadingTimer() => _adLoadingTimer;

  Future<void> fetchAdSetting() async {
    try {
      var result = await _httpService.get("/fetchSettings");
      if (result.statusCode == 200) {
        Settings settings = Settings.fromJson(result.data);
        _settingDao.save(
          showAd: settings.showAd,
          adLoadingTimer: settings.adLoadingTimer,
        );
        _showAd = settings.showAd;
        _adLoadingTimer = settings.adLoadingTimer;
      } else {
        _getFromDb();
      }
    } catch (e) {
      _getFromDb();
      _logger.e(e);
    }
  }

  Future<String> getOpenAppId() async {
    var setting = await _settingDao.get();
    if (setting != null && setting.openAppId.isNotEmpty) {
      return setting.openAppId;
    }
    return _accountRepo.openAppAdUnitId();
  }

  Future<String> getBannerId() async {
    var setting = await _settingDao.get();
    if (setting != null && setting.bannerId.isNotEmpty) {
      return setting.bannerId;
    }
    return _accountRepo.bannerAdUnitId();
  }

  void _getFromDb() async {
    var settings = await _settingDao.get();
    if (settings != null) {
      _adLoadingTimer = settings.adLoadingTimer;
      _showAd = settings.showAd;
    }
  }

  Future<bool> updateAdSetting(Settings settings) async {
    try {
      await _httpService.post("/updateSettings", settings.toJson());
      return true;
    } catch (e) {
      _logger.e(e);
    }
    return false;
  }
}
