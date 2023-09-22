import 'package:dog_datting_client/dao/PlaceDao.dart';
import 'package:dog_datting_client/db/Place.dart';
import 'package:dog_datting_client/services/placeService.dart';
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

  Future<bool> createNewPlace(Place place) async {
    _placeDao.save(place);
    var res = await _placeService.createNewPlace(place);
    if (res != null) {
      _placeDao.save(place);
      return true;
    }
    return false;
  }
}
