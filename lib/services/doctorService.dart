import 'package:dog_datting_client/dao/DoctorDao.dart';
import 'package:dog_datting_client/db/Doctor.dart';
import 'package:dog_datting_client/db/Location.dart';
import 'package:dog_datting_client/repo/account_repo.dart';
import 'package:dog_datting_client/repo/file_repo.dart';

import 'package:get_it/get_it.dart';
import 'package:dog_datting_client/services/HttpService.dart';
import 'package:dog_datting_client/models/Post.dart' as models;

class DoctorService {
  final _httpService = GetIt.I.get<HttpService>();
  final _doctorDao = GetIt.I.get<DoctorDao>();
  final _fileRepo = GetIt.I.get<FileRepo>();
  final _accountRepo = GetIt.I.get<AccountRepo>();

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

  Future<void> rate(int rate, Doctor doctor) async {
    try {
      var res = await _httpService.post("/rateDoctor", {
        'rate': rate,
        'ownerId': doctor.ownerId,
        'requester': _accountRepo.currentUserId
      });
      if (res.statusCode == 200) {
        _doctorDao.save(doctor..rate = res.data as int);
      }
    } catch (e) {
      print(e);
    }
  }

  void _saveDoctors(dynamic data) {
    List<dynamic> posts = data as List<dynamic>;

    for (var element in posts) {
      Doctor doctor = Doctor(
          ownerId: element["ownerId"] as String,
          name: element["name"] as String,
          rate: element["rate"] as int,
          locationDetails: element["locationDetails"]??"",
          location: Location.fromJson(element["location"]),
          avatarInfo: element["avatarInfo"] as String,
          description: element["description"] as String);
      if (element["locationInfo"] != null) {
        doctor.locationInfo = Location.fromJson(element["locationInfo"]);
      }
      _doctorDao.save(doctor);
    }
  }

  Future<Doctor?> postNewDoctor(Doctor doctor) async {
    try {
      var fileUuid = doctor.avatarInfo.isNotEmpty
          ? await _fileRepo.uploadFile(doctor.avatarInfo)
          : "";
      if (fileUuid != null) {
        models.Doctor model = models.Doctor(
            description: doctor.description,
            avatarInfo: fileUuid,
            locationDetails: doctor.locationDetails,
            ownerId: doctor.ownerId,
            name: doctor.name,
            locationInfo: doctor.locationInfo,
            location: doctor.location);

        await _httpService.post("/saveDoctor", model.toJson());
        return doctor..avatarInfo = fileUuid;
      }
    } catch (e) {
      print(e.toString());
    }
    return null;
  }
}
