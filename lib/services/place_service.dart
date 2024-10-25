import 'package:dog_datting_client/db/Place.dart';
import 'package:dog_datting_client/repo/account_repo.dart';
import 'package:dog_datting_client/services/http_service.dart';
import 'package:dog_datting_client/services/file_service.dart';
import 'package:get_it/get_it.dart';
import 'package:logger/logger.dart';

class PlaceService {
  final _service = GetIt.I.get<HttpService>();
  final _fileService = GetIt.I.get<FileService>();
  final _logger = Logger();

  Future<List<Place>?> fetchPlaces() async {
    try {
      var res = await _service.get("/fetchPlaces/0");
      if (res.statusCode == 200) {
        List<Place> result = [];
        for (var n in (res.data as List<dynamic>)) {
          var l = Place.fromJson(n);
          if (l != null) {
            result.add(l);
          }
        }
        return result;
      }
    } catch (e) {
      _logger.e(e);
    }
    return null;
  }

  Future<Place?> createNewPlace(Place place, String email) async {
    try {
      String fileUuid = "";
      if (place.fileUuids.isNotEmpty) {
        fileUuid = await _fileService.uploadFilesPacket(place.fileUuids) ?? "";
      }
      var res = await _service.post(
          "/createNewPlace",
          place.toJson(
              fileUuid, email, GetIt.I.get<AccountRepo>().currentUserId));
      if (res.statusCode == 200) {
        place.id = res.data as int;
        return place;
      }
    } catch (e) {
      _logger.e(e);
    }
    return null;
  }

  Future<bool> delete(int id) async {
    try {
      await _service.get("/deletePlace/$id");
      return true;
    } catch (e) {
      _logger.e(e);
    }
    return false;
  }
}
