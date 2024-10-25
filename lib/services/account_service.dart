import 'package:dio/dio.dart';
import 'package:dog_datting_client/models/user_model.dart';
import 'package:dog_datting_client/services/http_service.dart';
import 'package:get_it/get_it.dart';
import 'package:logger/logger.dart';

class AccountService {
  final _httpService = GetIt.I.get<HttpService>();
  final _logger = Logger();

  Future<Response<dynamic>?> sendRecoverEmail({required String email}) async {
    try {
      var res = await _httpService.get(
        "/recoveryEmail/$email",
      );
      return res;
    } catch (e) {
      _logger.e(e);
    }
    return null;
  }

  Future<Response<dynamic>?> recovery(
      {required String email,
      required String password,
      required int code}) async {
    try {
      var res = await _httpService.post("/recovery",
          Recovery(email: email, password: password, code: code).toJson());
      return res;
    } catch (e) {
      _logger.e(e);
    }
    return null;
  }

  Future<Response> singingByEmail(
          {required String email,
          required String password,
          required String username,
          required String name}) =>
      _httpService.post(
          "/singingByEmail",
          SignupByEmail(
                  email: email,
                  password: password,
                  username: username,
                  name: name)
              .toJson());

  Future<Response> loginByEmail(
      {required String email, required String password}) async {
    return await _httpService.post(
        "/login", LoginByEmail(email: email, password: password).toJson());
  }

  Future<bool> usernameExit(String username) async {
    try {
      var res = await _httpService.get("/checkUsername/$username");
      return res.statusCode == 200 && res.data as bool;
    } catch (e) {
      _logger.e(e);
    }
    return false;
  }

  Future<String?> sendVerificationCode(
      {required int code, required String user}) async {
    try {
      final res = await _httpService.post("/sendVerificationCode",
          SendVerificationCode(user: user, code: code).toJson());
      if (res.statusCode == 200) {
        return res.data!;
      }
    } catch (e) {
      _logger.e(e);
      return null;
    }
    return null;
  }

  void singUpByEmail(String email, String password) {}

  Future<bool> block(String userId) async {
    try {
      final res = await _httpService.get("/blockUser/$userId");
      return res.statusCode == 200;
    } catch (e) {
      _logger.e(e);
    }
    return false;
  }

  Future<bool> unBlock(String userId) async {
    try {
      final res = await _httpService.get("/unBlockUser/$userId");
      return res.statusCode == 200;
    } catch (e) {
      _logger.e(e);
    }
    return false;
  }
}
