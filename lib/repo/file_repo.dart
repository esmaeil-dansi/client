import 'dart:io';

import 'package:dog_datting_client/dao/FileInfoDao.dart';
import 'package:dog_datting_client/db/FileInfo.dart';
import 'package:dog_datting_client/services/file_service.dart';
import 'package:get_it/get_it.dart';

class FileRepo {
  final _fileDao = GetIt.I.get<FileInfoDao>();
  final _fileService = GetIt.I.get<FileService>();

  Future<void> saveLocalFile(String path) async =>
      await _fileDao.saveFile(FileInfo(0, path, path, ""));

  Future<File?> getFile(String uuid) async {
    var res = await _fileDao.getFile(uuid);
    if (res != null && (await File(res.details).exists())) {
      return File(res.details);
    } else {
      var res = await _fileService.downloadFile(uuid);
      if (res != null) {
        _fileDao.saveFile(FileInfo(0, uuid, res.path, ""));
        return res;
      }
    }
    return null;
  }

  Future<String?> uploadFile(String path) async =>
      await (_fileService.uploadFile(path));

  Future<String?> uploadMessageFile(String path) async {
    return await (_fileService.uploadMessageFile(path));
  }

  Stream<FileInfo?> watch(String id) => _fileDao.watch(id);

  Future<File?> getAvatar(String uuid, {bool isAvatar = false}) async {
    var res = await _fileDao.getFile(uuid);
    if (res != null) {
      if (await File(res.details).exists() &&
          File(res.details).lengthSync() > 0) {
        return File(res.details);
      }
    } else {
      var file = isAvatar
          ? await _fileService.downloadAvatar(uuid)
          : await _fileService.downloadFile(uuid);
      if (file != null && file.lengthSync() > 0) {
        await _fileDao.saveFile(FileInfo(1, uuid, file.path, ""));
        return file;
      }
    }
  }

  Future<bool> uploadAvatar(String path, String uuid) async {
    if (await _fileService.uploadAvatar(path, uuid)) {
      _fileDao.saveFile(FileInfo(1, uuid, path, ""));
      return true;
    }
    return false;
  }
}
