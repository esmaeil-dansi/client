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
        await _upload(path, "/uploadGroupFile/$filePacketUuid");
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
      var res = await _upload(path, "/uploadMessageFile");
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
      var res = await _upload(path, "/saveAvatar/$uuid");
      return res != null && res.statusCode == 200;
    } catch (e) {
      print(e);
    }
    return false;
  }

  Future<String?> uploadFile(String path) async {
    try {
      var res = await _upload(path, "/uploadFile");
      if (res != null && res.statusCode == 200) {
        return res.data.toString();
      }
    } catch (e) {
      print(e);
    }
    return null;
  }

  Future<Response<dynamic>?> _upload(String path, String uri) async {
    FormData formData = FormData.fromMap({
      "file": MultipartFile.fromBytes(
        File(path).readAsBytesSync(),
        filename: _getFileName(path),
        contentType: MediaType.parse("application/octet-stream"),
      )
    });
    return await _dio.post(uri,
        data: formData,
        options: Options(
          followRedirects: false,
          validateStatus: (status) => true,
        ));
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
