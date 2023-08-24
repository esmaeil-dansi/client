import 'package:dog_datting_client/models/Location.dart' as m;
import 'package:dog_datting_client/services/HttpService.dart';
import 'package:get_it/get_it.dart';
import 'package:geocoding/geocoding.dart';
// import 'package:geolocator/geolocator.dart' as geo;

class UserService {
  final _httpService = GetIt.I.get<HttpService>();

  Map<String, m.Location> userLocations = {};

  Future<m.Location?> getLocation(String userId) async {
    try {
      if (userLocations[userId] != null) {
        return userLocations[userId];
      } else {
        var res = await _httpService.get("/getLocation/$userId");
        if (res.statusCode == 200) {
          m.Location location = m.Location(
              latitude: res.data["latitude"] as double,
              longitude: res.data["longitude"] as double);
          userLocations[userId] = location;
          return location;
        }
      }
    } catch (e) {
      return null;
    }
  }

  Future<String?> getNameOfLocation(m.Location location) async {
    try {
      List<Placemark> placemarks = await placemarkFromCoordinates(
        location.latitude,
        location.longitude,
      );
      print(placemarks[0]);
      return placemarks[0].name;
    } catch (err) {}
  }
}
