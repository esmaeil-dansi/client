import 'package:dio/dio.dart';
import 'package:dog_datting_client/utils/constance.dart';

class HttpService {

  final _dio = Dio(BaseOptions(baseUrl: ADDRESS));

  Future<Response> get(String path) async =>
      _dio.get(path, options: Options(sendTimeout: const Duration(seconds: 5)));

  Future<Response> post(String path, Object data) => _dio.post(path,
      data: data, options: Options(sendTimeout: const Duration(seconds: 5)));
}
