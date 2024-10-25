import 'dart:convert';

import 'package:dog_datting_client/models/german_city.dart';
import 'package:dog_datting_client/models/user_model.dart';
import 'package:dog_datting_client/repo/account_repo.dart';
import 'package:dog_datting_client/services/http_service.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:get_it/get_it.dart';
import 'package:logger/logger.dart';

class LocationService {
  final _httpService = GetIt.I.get<HttpService>();
  final _accountRepo = GetIt.I.get<AccountRepo>();
  final _logger = Logger();

  Set<String> germanStates = {};
  List<GermanCity> germanCities = [];

  LocationService() {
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
      _logger.e(e);
    }
  }

  Future<Position> getPosition() async {
    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      await Geolocator.requestPermission();
    }
    return await Geolocator.getCurrentPosition();
  }

  Future<bool> checkPermission() async {
    var permission = await Geolocator.checkPermission();
    return (permission == LocationPermission.denied ||
        permission == LocationPermission.deniedForever);
  }

  Future<bool> shareLocation() async {
    try {
      await _shareLocation(await getPosition());
      return true;
    } catch (e) {
      _logger.e(e);
    }
    return false;
  }

  Future<bool> _shareLocation(Position position) async {
    try {
      await _httpService.post(
          "/shareLocation/${_accountRepo.currentUserId}",
          ShareLocation(lon: position.longitude, lat: position.latitude)
              .toJson());
      return true;
    } catch (e) {
      _logger.e(e);
    }
    return false;
  }

  Future<Location?> getLocationFromAddress(String address) async {
    try {
      if(kDebugMode){
        address ="Amphiteatre Parkway, Mountain View";
      }
      return (await locationFromAddress(address)).first;
    } catch (e) {
      _logger.e(e);
      return null;
    }
  }

  Future<String?> getNameOfLocation(
      {required double latitude, required double longitude}) async {
    try {
      var res = await placemarkFromCoordinates(latitude, longitude);
      return "${res.first.country} - ${res.first.subAdministrativeArea}";
    } catch (e) {
      _logger.e(e);
    }
    return null;
  }
}
