import 'package:dog_datting_client/dao/PlaceDao.dart';
import 'package:dog_datting_client/db/Place.dart';
import 'package:dog_datting_client/repo/account_repo.dart';
import 'package:dog_datting_client/screen/shared/res.dart';
import 'package:dog_datting_client/services/place_service.dart';
import 'package:get_it/get_it.dart';

class PlaceRepo {
  final _placeDao = GetIt.I.get<PlaceDao>();
  final _placeService = GetIt.I.get<PlaceService>();
  final _accountRepo = GetIt.I.get<AccountRepo>();

  Future<void> fetchPlaces() async {
    var res = await _placeService.fetchPlaces();
    if (res != null) {
      res.forEach((element) async {
        await _placeDao.save(element);
      });
    }
  }

  Future<void> delete(Place place) async {
    if (await _placeService.delete(place.id)) {
      _placeDao.delete(place.id);
    }
  }

  Stream<List<Place>?> watch() => _placeDao.watchAll();

  Future<ResultStatus> createNewPlace(Place place, String email) async {
    var res = await _placeService.createNewPlace(place, email);
    if (res != null && _accountRepo.isAdmin) {
      _placeDao.save(res);
      fetchPlaces();
      return ResultStatus.SUCCESS;
    }
    if (res != null) {
      return ResultStatus.ADMIN_APPROVAL;
    }
    return ResultStatus.FAILED;
  }
}
