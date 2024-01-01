import 'package:dog_datting_client/dao/PlaceDao.dart';
import 'package:dog_datting_client/db/Place.dart';
import 'package:dog_datting_client/services/place_service.dart';
import 'package:get_it/get_it.dart';

class PlaceRepo {
  final _placeDao = GetIt.I.get<PlaceDao>();
  final _placeService = GetIt.I.get<PlaceService>();

  Future<void> fetchPlaces() async {
    var res = await _placeService.fetchPlaces();
    if (res != null) {
      res.forEach((element) async {
        await _placeDao.save(element);
      });
    }
  }

  Stream<List<Place>?> watch() => _placeDao.watchAll();

  Future<bool> createNewPlace(Place place) async =>
      (await _placeService.createNewPlace(place)) != null;
}
