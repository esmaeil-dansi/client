import 'package:dog_datting_client/services/accountService.dart';
import 'package:location/location.dart';
import 'package:get_it/get_it.dart';

class LocationUtils {
  final _accountService = GetIt.I.get<AccountService>();
  Location location = Location();

  Future<bool> shareLocation() async {
    try {
      if ((await location.hasPermission()) == PermissionStatus.granted) {
        _shareLocation(await location.getLocation());
        return true;
      } else {
        var req = await location.requestPermission();
        if (req == PermissionStatus.granted) {
          _shareLocation(await location.getLocation());
          return true;
        }
      }
    } catch (e) {}
    return false;
  }

  void _shareLocation(LocationData? locationData) {
    if (locationData != null) {
      _accountService.shareLocation(
          latitude: locationData.latitude!, longitude: locationData.longitude!);
    }
  }
}
