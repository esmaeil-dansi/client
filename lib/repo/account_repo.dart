import 'package:dio/dio.dart';
import 'package:dog_datting_client/dao/AccountDao.dart';
import 'package:dog_datting_client/db/Account.dart';
import 'package:dog_datting_client/db/User.dart';
import 'package:dog_datting_client/repo/user_repo.dart';
import 'package:dog_datting_client/services/account_service.dart';
import 'package:dog_datting_client/utils/constance.dart';
import 'package:flutter/foundation.dart';
import 'package:get_it/get_it.dart';
import 'package:hive/hive.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AccountRepo {
  final _accountDao = GetIt.I.get<AccountDao>();
  final _accountService = GetIt.I.get<AccountService>();

  AccountRepo() {
    _init();
  }

  Future<void> _init() async {
    sharedPreferences = await SharedPreferences.getInstance();
  }

  String currentUserId = '';
  String accessToken = "";
  bool isAdmin = false;

  String openAppAdUnitId() => 'ca-app-pub-5119069787404650/1068776723';

  String bannerAdUnitId() => 'ca-app-pub-5119069787404650/8197253867';

  late SharedPreferences sharedPreferences;

  Future<String> getUsername() async => (await _accountDao.getAccount())!.name;

  Future<bool> sendRecoveryEmail({required String email}) async {
    var res = await _accountService.sendRecoverEmail(
      email: email,
    );
    if (res != null && res.statusCode == 200) {
      return true;
    }
    return false;
  }

  bool isBlock(String userId) {
    var b = sharedPreferences.getStringList("block");
    return b?.contains(userId) ?? false;
  }

  Future<bool> block(String userId) async {
    var res = await _accountService.block(userId);
    if (res) {
      var b = sharedPreferences.getStringList("block") ?? [];
      b.add(userId);
      sharedPreferences.setStringList("block", b);
      return true;
    }
    return false;
  }

  Future<bool> unBlock(String userId) async {
    var res = await _accountService.unBlock(userId);
    if (res) {
      var b = sharedPreferences.getStringList("block") ?? [];
      b.remove(userId);
      sharedPreferences.setStringList("block", b);
      return true;
    }
    return false;
  }

  Future<bool> recovery(
      {required String email,
      required String password,
      required int code}) async {
    var res = await _accountService.recovery(
        email: email, password: password, code: code);
    if (res != null && res.statusCode == 200) {
      return true;
    }
    return false;
  }

  Future<bool> isLogin() async {
    var version = sharedPreferences.getString("version");
    if (version == null) {
      sharedPreferences.setString("version", VERSION);
      await Hive.deleteFromDisk();
      return false;
    }
    accessToken = sharedPreferences.getString("access_token") ?? "";
    var account = await _accountDao.getAccount();
    currentUserId = account?.id ?? '';
    isAdmin = account?.isAdmin ?? false;
    if (currentUserId.isNotEmpty) {
      GetIt.I
          .get<UserRepo>()
          .saveUser(User(userId: currentUserId, name: account?.name ?? ""));
    }

    return accessToken.isNotEmpty;
  }

  Future<(bool, String)> loginByEmail(
      {required String email, required String password}) async {
    try {
      var res =
          await _accountService.loginByEmail(email: email, password: password);
      if (res.statusCode == 200 && res.data != null) {
        currentUserId = res.data["id"].toString();
        isAdmin = res.data['admin'] as bool;
        accessToken = res.data['token'];
        sharedPreferences.setString("access_token", accessToken);
        _accountDao.save(Account(
            email: email,
            isAdmin: res.data['admin'],
            username: res.data["username"],
            name: res.data["name"],
            isLogged: true,
            id: res.data["id"]));
        GetIt.I.get<UserRepo>().fetchCurrentUsrInfo();
        return (true, "");
      }
    } on DioError catch (e) {
      if (e.response?.statusCode == 400) {
        return (false, "password not correct");
      } else if (e.response?.statusCode == 404) {
        return (false, "user not found");
      }
    } catch (e) {
      if (kDebugMode) {
        print(e);
      }
    }

    return (false, "error");
  }

  bool isCurrentUser(String userId) => currentUserId == userId;

  Future<String> singingByEmail(
      {required String email,
      required String password,
      required String username,
      required String name}) async {
    try {
      await _accountService.singingByEmail(
          email: email, password: password, username: username, name: name);

      _accountDao.save(Account(
        email: email,
        username: username,
        name: name,
      ));
      return "";
    } on DioError catch (e) {
      if (e.response?.statusCode == 400) {
        return ("this email is already used");
      }
    } catch (e) {
      print(e);
    }
    return ("error");
  }

  Future<bool> usernameIsExit(String username) =>
      _accountService.usernameExit(username);

  Future<bool> sendVerificationCode({required int code}) async {
    var account = await _accountDao.getAccount();
    if (account != null) {
      var res = await _accountService.sendVerificationCode(
          code: code, user: account.email);
      if (res != null) {
        GetIt.I.get<AccountRepo>().currentUserId = res;
        _accountDao
            .save(Account(id: res, email: account.email, isLogged: true));
        return true;
      }
    }

    return false;
  }

  Future<void> logout() async {
    try {
      await Hive.deleteFromDisk();
    } catch (_) {}
  }
}
