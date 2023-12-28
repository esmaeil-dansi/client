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

  Map<String, dynamic> toJson() => {
    'password': password,
    'email': email,
    'username': username,
    'name': name
  };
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