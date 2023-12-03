import 'dart:convert';

import 'package:dog_datting_client/models/GermanCity.dart';
import 'package:dog_datting_client/repo/account_repo.dart';
import 'package:dog_datting_client/services/accountService.dart';
import 'package:flutter/services.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get_it/get_it.dart';

class LocationUtils {
  final _accountService = GetIt.I.get<AccountService>();

  Set<String> germanStates = {};
  List<GermanCity> germanCities = [];

  LocationUtils() {
    loadCities();
  }

  List<GermanCity> getCitiesOfState(String state) {
    return germanCities.where((element) => element.state == state).toList();
  }

  Future<void> loadCities() async {
    try {
      String data = await rootBundle.loadString("assets/german.json");
      List<dynamic> d = json.decode(data);
      germanCities = d.map((e) => GermanCity.fromJson(e)).toList();
      for (var element in germanCities) {
        germanStates.add(element.state);
      }
    } catch (e) {
      print(e.toString());
    }
  }

  Future<GermanCity?> getLocation() async {
    // try {
    //   if ((await location.hasPermission()) == PermissionStatus.granted) {
    //     return (await _extractLocation());
    //   } else {
    //     var req = await location.requestPermission();
    //     if (req == PermissionStatus.granted) {
    //       return _extractLocation();
    //     }
    //   }
    // } catch (e) {}
  }

  Future<GermanCity?> _extractLocation() async {
    // var res = await location.getLocation();
    //
    // String? name = await getNameOfLocation(
    //     latitude: res.latitude!, longitude: res.longitude!);
    // if (name != null) {
    //   return GermanCity(
    //       coords: Coords(res.latitude!, res.longitude!), name: name, state: "");
    // }
  }

  Future<bool> shareLocation() async {
    try {
      bool serviceEnabled;
      LocationPermission permission;

      // Test if location services are enabled.
      serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        return false;
      }

      permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          return false;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        return false;
      }

      var res = await Geolocator.getCurrentPosition();
      _shareLocation(res);

      return true;
    } catch (e) {
      print(e.toString());
    }
    return false;
  }

  void _shareLocation(Position position) {
    _accountService.shareLocation(
        latitude: position.latitude,
        longitude: position.longitude,
        uid: GetIt.I.get<AccountRepo>().currentUserId);
  }

  Future<String?> getNameOfLocation(
      {required double latitude, required double longitude}) async {
    try {
      return germanCities
          .firstWhere((element) =>
              element.coords.lon == longitude && element.coords.lat == latitude)
          .name;
      // List<ge.Placemark> placemarks = await ge.placemarkFromCoordinates(
      //   latitude,
      //   longitude,
      // );
      // print(placemarks[0]);
      // return placemarks[0].name;
    } catch (e) {
      print(e.toString());
    }
    return null;
  }
}
