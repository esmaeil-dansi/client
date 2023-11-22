import 'package:dog_datting_client/dao/AccountDao.dart';
import 'package:dog_datting_client/db/Account.dart';
import 'package:dog_datting_client/db/User.dart';
import 'package:dog_datting_client/repo/UserRepo.dart';
import 'package:dog_datting_client/repo/fileRepo.dart';
import 'package:dog_datting_client/services/accountService.dart';
import 'package:dog_datting_client/services/fileService.dart';
import 'package:get_it/get_it.dart';

class AccountRepo {
  final _accountDao = GetIt.I.get<AccountDao>();
  final _accountService = GetIt.I.get<AccountService>();

  String currentUserId = '';
  bool isAdmin = false;

  Future<bool> singingByEmail(
      {required String email,
      required String password,
      required String username,
      required String name}) async {
    var res = await _accountService.singingByEmail(
        email: email, password: password, username: username, name: name);
    if (res == 200) {
      _accountDao.save(Account(
        email: email,
        username: username,
        name: name,
      ));
      return true;
    }
    return false;
  }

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
    var account = await _accountDao.getAccount();
    currentUserId = account?.id ?? '';
    isAdmin = account?.isAdmin??false;
    if (currentUserId.isNotEmpty) {
      GetIt.I
          .get<UserRepo>()
          .saveUser(User(userId: currentUserId, name: account?.name ?? ""));
    }

    return account?.isLogged ?? false;
  }

  Future<(bool, String)> loginByEmail(
      {required String email, required String password}) async {
    var res =
        await _accountService.loginByEmail(email: email, password: password);
    if (res != null) {
      if (res.statusCode == 200 && res.data != null) {
        currentUserId = res.data["id"].toString();
        isAdmin = res.data['admin'] as bool;
        //todo
        _accountDao.save(Account(
            email: email,
            isAdmin: res.data['admin'],
            username: res.data["username"],
            name: res.data["name"],
            isLogged: true,
            id: res.data["id"]));
        GetIt.I.get<UserRepo>().fetchCurrentUsrInfo();
        return (true, "");
      } else if (res.statusCode == 400) {
        return (false, "password not correct");
      }
    }
    return (false, "error");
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

  delete() {
    _accountDao.delete();
  }
}
