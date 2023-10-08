import 'package:dio/dio.dart';

class AccountService {
  final _dio = Dio(BaseOptions(baseUrl: "http://85.214.33.87:8090"));

  Future<int> singingByEmail(
      {required String email,
      required String password,
      required String username,
      required String name}) async {
    try {
      var res = await _dio.post("/singingByEmail",
          data: SignupByEmail(
                  email: email,
                  password: password,
                  username: username,
                  name: name)
              .toJson());
      return res.statusCode!;
    } catch (e) {
      print(e.toString());
    }
    return 500;
  }

  Future<Response<dynamic>?> sendRecoverEmail({required String email}) async {
    try {
      var res = await _dio.get(
        "/recoveryEmail/$email",
      );
      return res;
    } catch (e) {
      print(e.toString());
    }
    return null;
  }

  Future<Response<dynamic>?> recovery(
      {required String email,
      required String password,
      required int code}) async {
    try {
      var res = await _dio.post("/recovery",
          data:
              Recovery(email: email, password: password, code: code).toJson());
      return res;
    } catch (e) {
      print(e.toString());
    }
    return null;
  }

  Future<Response<dynamic>?> loginByEmail(
      {required String email, required String password}) async {
    Response? res;
    try {
      res = await _dio.post("/login",
          data: LoginByEmail(email: email, password: password).toJson());
      return res;
    } catch (e) {
      print(e.toString());
      return res;
    }
  }

  void shareLocation(
      {required double latitude,
      required double longitude,
      required String uid}) {
    try {
      _dio.post("/shareLocation/$uid",
          data: ShareLocation(lon: longitude, lat: latitude).toJson());
    } catch (e) {
      print(e);
    }
  }

  Future<bool> usernameExit(String username) async {
    try {
      var res = await _dio.get("/checkUsername/$username");
      return res.statusCode == 200 && res.data as bool;
    } catch (e) {
      print(e.toString());
    }
    return false;
  }

  Future<String?> sendVerificationCode(
      {required int code, required String user}) async {
    try {
      final responce = await _dio.post("/sendVerificationCode",
          data: SendVerificationCode(user: user, code: code).toJson());
      if (responce.statusCode == 200) {
        return responce.data!;
      }
    } catch (e) {
      return null;
    }
    return null;
  }

  void singUpByEmail(String email, String password) {}
}

class LoginByEmail {
  String email;
  String password;

  LoginByEmail({required this.email, required this.password});

  Map<String, dynamic> toJson() => {
        'password': password,
        'email': email,
      };
}

class SignupByEmail {
  String email;
  String password;
  String username;
  String name;

  SignupByEmail(
      {required this.email,
      required this.password,
      required this.username,
      this.name = ""});

  Map<String, dynamic> toJson() =>
      {'password': password, 'email': email, 'username': username, 'name': name};
}

class Recovery {
  String email;
  String password;
  int code;

  Recovery({required this.email, required this.password, required this.code});

  Map<String, dynamic> toJson() =>
      {'password': password, 'email': email, 'code': code};
}

class SendVerificationCode {
  String user;
  int code;

  SendVerificationCode({required this.user, required this.code});

  Map<String, dynamic> toJson() => {
        'code': code,
        'user': user,
      };
}

class ShareLocation {
  double lat;
  double lon;

  ShareLocation({required this.lat, required this.lon});

  Map<String, dynamic> toJson() => {
        'lat': lat,
        'lon': lon,
      };
}
