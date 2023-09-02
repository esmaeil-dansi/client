
import 'package:dog_datting_client/dao/UserDao.dart';
import 'package:dog_datting_client/db/User.dart';
import 'package:dog_datting_client/repo/AccountRepo.dart';
import 'package:dog_datting_client/services/userService.dart';
import 'package:get_it/get_it.dart';

class UserRepo {
  final Map<String, String> _names = {};
  final _userDao = GetIt.I.get<UserDao>();
  final _userService = GetIt.I.get<UserService>();
  final _accountRepo = GetIt.I.get<AccountRepo>();

  Future<String?> getName(String userId) async {
    if (_names[userId] != null) {
      return _names[userId];
    } else {
      if (userId == _accountRepo.currentUserId) {
        _names[userId] = await _accountRepo.getUsername();
      } else {
        User? user = await _userDao.get(userId);
        if (user != null && user.name.isNotEmpty) {
          _names[userId] = user.name;
        } else {
          String? name = await _userService.getUserName(userId);
          if (name != null) _names[userId] = name;
        }
      }
      return _names[userId];
    }
  }
}
