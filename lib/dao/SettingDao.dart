import 'package:dog_datting_client/db/Settings.dart';
import 'package:hive/hive.dart';

class SettingDao {
  final String _key = "settings";
  final String _itemKey = "settings_key";

  Future<void> save(
      {bool? showAd,
      int? adLoadingTimer,
      String? openAppId,
      String? bannerId}) async {
    var box = await _open();
    var s = box.get(_itemKey);
    box.put(
        _itemKey,
        Settings(
            showAd: showAd ?? s?.showAd ?? true,
            bannerId: bannerId ?? s?.bannerId ?? "",
            openAppId: openAppId ?? s?.openAppId ?? "",
            adLoadingTimer: adLoadingTimer ?? s?.adLoadingTimer ?? 10));
  }

  Future<Box<Settings>> _open() async {
    try {
      return Hive.openBox<Settings>(_key);
    } catch (e) {
      await Hive.deleteBoxFromDisk(_key);
      return Hive.openBox<Settings>(_key);
    }
  }

  Future<Settings?> get() async {
    try {
      final box = await _open();
      return box.get(_itemKey);
    } catch (e) {
      return null;
    }
  }
}
