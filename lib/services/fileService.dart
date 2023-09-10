import 'dart:io';

import 'package:dio/dio.dart';
import 'package:http_parser/http_parser.dart';
import 'package:uuid/uuid.dart';
import 'package:path_provider/path_provider.dart';

class FileService {
  Future<File> filePath(String fileUuid) async {
    final path = (await getApplicationDocumentsDirectory()).path;
    return File('$path/$fileUuid');
  }

  final Dio _dio = Dio(BaseOptions(baseUrl: "http://85.214.33.87:8090"));
  final _uuid = const Uuid();

  Future<String?> uploadPostFiles(List<String> paths) async {
    try {
      String filePacketUuid = _uuid.v4();
      for (String path in paths) {
        FormData formData = FormData.fromMap({
          "file": MultipartFile.fromBytes(
            File(path).readAsBytesSync(),
            filename: _getFileName(path),
            contentType: MediaType.parse("application/octet-stream"),
          )
        });

        await _dio.post("/upload/$filePacketUuid",
            data: formData,
            options: Options(
              followRedirects: false,
              // will not throw errors
              validateStatus: (status) => true,
            ));
      }
      return filePacketUuid;
    } catch (e) {
      print(e.toString());
      return null;
    }
  }

  String _getFileName(String path) => Platform.isAndroid
      ? path.split("/").last.replaceAll(".heic", ".jpg")
      : path.split("\\").last;

  Future<String?> uploadMessageFile(String path) async {
    try {
      FormData formData = FormData.fromMap({
        "file": MultipartFile.fromBytes(
          File(path).readAsBytesSync(),
          filename: _getFileName(path),
          contentType: MediaType.parse("application/octet-stream"),
        )
      });

      var res = await _dio.post("/uploadMessageFile",
          data: formData,
          options: Options(
            followRedirects: false,
            validateStatus: (status) => true,
          ));
      if (res.statusCode == 200) {
        return "http://85.214.33.87:8090/getFile/${res.data.toString()}";
      }
      return null;
    } catch (e) {
      print(e.toString());
      return null;
    }
  }

  Future<bool> uploadAvatar(String path, String uuid) async {
    try {
      FormData formData = FormData.fromMap({
        "file": MultipartFile.fromBytes(
          File(path).readAsBytesSync(),
          filename: _getFileName(path),
          contentType: MediaType.parse("application/octet-stream"),
        )
      });

      await _dio.post("/saveAvatar/$uuid",
          data: formData,
          options: Options(
            followRedirects: false,
            validateStatus: (status) => true,
          ));

      return true;
    } catch (e) {
      return false;
    }
  }

  Future<File?> downloadAvatar(String uuid) async {
    try {
      var res = await _dio.get(
        "/downloadAvatar/$uuid",
        options: Options(responseType: ResponseType.bytes),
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
        options: Options(responseType: ResponseType.bytes),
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
