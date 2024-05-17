import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/services.dart';
import 'package:get_it/get_it.dart';
import 'package:http_parser/http_parser.dart';
import 'package:uuid/uuid.dart';
import 'package:path_provider/path_provider.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';

import '../repo/account_repo.dart';

class FileService {
  Future<File> filePath(String fileUuid) async {
    final path =
        "${(await getApplicationDocumentsDirectory()).path}/DogDatting";
    return File('$path/$fileUuid');
  }

  final Dio _dio = Dio(BaseOptions(baseUrl: "http://85.214.33.87:8090"));
  final _uuid = const Uuid();

  Future<Uint8List> _compressImage(String path) async {
    try {
      var result = await FlutterImageCompress.compressWithFile(path,
          quality: 88, minHeight: 500, minWidth: 700);
      if (result != null) {
        return result;
      }
    } catch (e) {
      print(e);
    }
    return File(path).readAsBytesSync();
  }

  Future<String?> uploadFilesPacket(List<String> paths) async {
    try {
      String filePacketUuid = _uuid.v4();
      for (String path in paths) {
        var res = await _compressImage(
          path,
        );
        await _upload(
            res, _getFileName(path), "/uploadGroupFile/$filePacketUuid");
      }
      return filePacketUuid;
    } catch (e) {
      print(e.toString());
      return null;
    }
  }

  String _getFileName(String path) => Platform.isAndroid
      ? path.split("/").last.replaceAll(".heic", ".jpeg")
      : path.split("\\").last;

  Future<String?> uploadMessageFile(String path) async {
    try {
      var b = await _compressImage(path);
      var res = await _upload(b, _getFileName(path), "/uploadMessageFile");
      if (res != null && res.statusCode == 200) {
        return "http://85.214.33.87:8090/getFile/${res.data.toString()}";
      }
    } catch (e) {
      print(e.toString());
    }
    return null;
  }

  Future<bool> uploadAvatar(String path, String uuid) async {
    try {
      var b = await _compressImage(path);
      var res = await _upload(b, _getFileName(path), "/saveAvatar/$uuid");
      return res != null && res.statusCode == 200;
    } catch (e) {
      print(e);
    }
    return false;
  }

  Future<String?> uploadFile(String path) async {
    try {
      var b = await _compressImage(path);
      var res = await _upload(b, _getFileName(path), "/uploadFile");
      if (res != null && res.statusCode == 200) {
        return res.data.toString();
      }
    } catch (e) {
      print(e);
    }
    return null;
  }

  Future<Response<dynamic>?> _upload(
      Uint8List bytes, String name, String uri) async {
    FormData formData = FormData.fromMap({
      "file": MultipartFile.fromBytes(
        bytes,
        filename: name,
        contentType: MediaType.parse("application/octet-stream"),
      )
    });
    return await _dio.post(uri,
        data: formData,
        options: Options(
            followRedirects: false,
            validateStatus: (status) => true,
            headers: {
              "Authorization": GetIt.I.get<AccountRepo>().accessToken
            }));
  }

  Future<File?> downloadAvatar(String uuid) async {
    try {
      var res = await _dio.get(
        "/downloadAvatar/$uuid",
        options: Options(
            responseType: ResponseType.bytes,
            headers: {"Authorization": GetIt.I.get<AccountRepo>().accessToken}),
      );
      if (res.statusCode == 200 && res.data != null) {
        var file = await filePath(uuid + ".jpeg");
        await file.writeAsBytes(res.data);
        return file;
      }
    } catch (e) {
      print(e.toString());
    }
    return null;
  }

  Future<File?> downloadFile(String uuid) async {
    try {
      var res = await _dio.get(
        "/download/$uuid",
        options: Options(
            responseType: ResponseType.bytes,
            headers: {"Authorization": GetIt.I.get<AccountRepo>().accessToken}),
      );
      var file = await filePath(uuid);
      await file.writeAsBytes(res.data);
      return file;
    } catch (e) {
      print(e.toString());
    }
    return null;
  }
}
