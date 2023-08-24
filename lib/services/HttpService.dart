import 'package:dio/dio.dart';

class HttpService {
  final _dio = Dio(BaseOptions(baseUrl: "http://85.214.33.87:8090"));

  Future<Response> get(String path) async => _dio.get(path);

  Future<Response> post(String path, Object data) =>
      _dio.post(path, data: data);
}
