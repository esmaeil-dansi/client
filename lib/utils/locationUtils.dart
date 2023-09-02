import 'dart:convert';

import 'package:dog_datting_client/models/GermanCity.dart';
import 'package:dog_datting_client/services/accountService.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
// import 'package:location/location.dart';
import 'package:get_it/get_it.dart';
import 'package:geocoding/geocoding.dart' as ge;

class LocationUtils {
  final _accountService = GetIt.I.get<AccountService>();
  // Location location = Location();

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
    // try {
    //   if ((await location.hasPermission()) == PermissionStatus.granted) {
    //     _shareLocation(await location.getLocation());
    //     return true;
    //   } else {
    //     var req = await location.requestPermission();
    //     if (req == PermissionStatus.granted) {
    //       _shareLocation(await location.getLocation());
    //       return true;
    //     }
    //   }
    // } catch (e) {}
    return false;
  }

  // void _shareLocation(LocationData? locationData) {
  //   if (locationData != null) {
  //     _accountService.shareLocation(
  //         latitude: locationData.latitude!, longitude: locationData.longitude!);
  //   }
  // }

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
