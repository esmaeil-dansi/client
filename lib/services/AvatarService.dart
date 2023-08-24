import 'package:dog_datting_client/dao/AvatarDao.dart';
import 'package:get_it/get_it.dart';

class AvatarService {
  var _avatrDao = GetIt.I.get<AvatarDao>();

  Future<void> fetchAvatar(String userId) async {}

  Future<void> changeAvatar(String filePAth) async {}
}
