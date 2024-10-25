import 'package:dog_datting_client/dao/DoctorDao.dart';
import 'package:dog_datting_client/db/Doctor.dart';
import 'package:dog_datting_client/repo/account_repo.dart';
import 'package:dog_datting_client/repo/file_repo.dart';
import 'package:dog_datting_client/screen/shared/res.dart';
import 'package:flutter/material.dart';

import 'package:get_it/get_it.dart';
import 'package:dog_datting_client/services/http_service.dart';
import 'package:logger/logger.dart';

class DoctorService {
  final _httpService = GetIt.I.get<HttpService>();
  final _doctorDao = GetIt.I.get<DoctorDao>();
  final _fileRepo = GetIt.I.get<FileRepo>();
  final _accountRepo = GetIt.I.get<AccountRepo>();
  final _logger = Logger();

  Future<void> fetchDoctors() async {
    try {
      final response = await _httpService.get(
        "/fetchDoctors/${0}",
      );
      _saveDoctors(response.data);
    } catch (e) {
      _logger.e(e.toString());
    }
  }

  Future<void> deleteDoctor(Doctor doctor) async {
    try {
      var res = await _httpService.get("/deleteDoctor/${doctor.id}");
      if (res.statusCode == 200) {
        _doctorDao.delete(doctor.id);
      }
    } catch (e) {
      _logger.e(e);
    }
  }

  Future<void> rate(int rate, Doctor doctor) async {
    try {
      var res = await _httpService.post("/rateDoctor", {
        'id': doctor.id,
        'rate': rate,
        'requester': _accountRepo.currentUserId
      });
      if (res.statusCode == 200) {
        _doctorDao.save(doctor..rate = res.data as int);
      }
    } catch (e) {
      _logger.e(e);
    }
  }

  void _saveDoctors(dynamic data) {
    for (var element in (data as List<dynamic>)) {
      Doctor? doctor = Doctor.fromJson(element);
      if (doctor != null) {
        _doctorDao.save(doctor);
      }
    }
  }

  Future<ResultStatus> createNewDoctor(Doctor doctor, String email) async {
    try {
      var fileUuid = doctor.avatarInfo.isNotEmpty
          ? await _fileRepo.uploadFile(doctor.avatarInfo)
          : "";
      if (fileUuid != null) {
        doctor.avatarInfo = fileUuid;
        var res = await _httpService.post(
            "/saveDoctor",
            doctor.toJson(fileUuid,
                email: email,
                requester: GetIt.I.get<AccountRepo>().currentUserId));
        if (_accountRepo.isAdmin) {
          fetchDoctors();

          return ResultStatus.SUCCESS;
        }
        return ResultStatus.ADMIN_APPROVAL;
      }
    } catch (e) {
      _logger.e(e);
    }
    return ResultStatus.FAILED;
  }
}
