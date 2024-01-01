import 'dart:convert';

import 'package:dog_datting_client/models/german_city.dart';
import 'package:dog_datting_client/models/user_model.dart';
import 'package:dog_datting_client/repo/account_repo.dart';
import 'package:dog_datting_client/services/http_service.dart';
import 'package:flutter/services.dart';
import 'package:geolocator/geolocator.dart';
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

  Future<bool> shareLocation() async {
    try {

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          return false;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        return false;
      }
      await _shareLocation(await Geolocator.getCurrentPosition());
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

  Future<String?> getNameOfLocation(
      {required double latitude, required double longitude}) async {
    try {
      return germanCities
          .firstWhere((element) =>
              element.latLng.longitude == longitude &&
              element.latLng.latitude == latitude)
          .name;
    } catch (e) {
      _logger.e(e);
    }
    return null;
  }
}
