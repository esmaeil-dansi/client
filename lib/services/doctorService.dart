import 'package:dog_datting_client/dao/DoctorDao.dart';
import 'package:dog_datting_client/db/Doctor.dart';
import 'package:dog_datting_client/db/Location.dart';
import 'package:dog_datting_client/services/fileService.dart';
import 'package:get_it/get_it.dart';
import 'package:dog_datting_client/services/HttpService.dart';
import 'package:dog_datting_client/models/Post.dart' as models;

class DoctorService {
  final _httpService = GetIt.I.get<HttpService>();
  final _doctorDao = GetIt.I.get<DoctorDao>();
  final _fileService = GetIt.I.get<FileService>();

  Future<void> fetchDoctors() async {
    try {
      final response = await _httpService.get(
        "/fetchDoctors/${0}",
      );
      _saveDoctors(response.data);
    } catch (e) {
      print(e.toString());
    }
  }

  void _saveDoctors(dynamic data) {
    List<dynamic> posts = data as List<dynamic>;

    for (var element in posts) {
      Doctor doctor = Doctor(
          ownerId: element["ownerId"] as String,
          name: element["name"] as String,
          rate: element["rate"] as int,
          location: Location(
              lat: element["location"]["lat"] as double,
              lon: element["location"]["lon"] as double),
          avatarInfo: element["avatarInfo"] as String,
          description: element["description"] as String);
      _doctorDao.save(doctor);
    }
  }

  Future<Doctor?> postNewDoctor(Doctor doctor) async {
    try {
      var fileUuid = doctor.avatarInfo.isNotEmpty
          ? await _fileService.uploadMessageFile(doctor.avatarInfo)
          : "";
      if (fileUuid != null) {
        fileUuid = "http://85.214.33.87:8090/getFile/$fileUuid";
        models.Doctor model = models.Doctor(
            description: doctor.description,
            avatarInfo: fileUuid,
            ownerId: doctor.ownerId,
            name: doctor.name,
            location: models.Location(
                lon: doctor.location.lon, lat: doctor.location.lat));

        await _httpService.post("/saveDoctor", model.toJson());
        return doctor..avatarInfo = fileUuid;
      }
    } catch (e) {
      print(e.toString());
    }
    return null;
  }
}
