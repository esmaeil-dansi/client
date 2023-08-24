import 'package:dog_datting_client/db/Account.dart';
import 'package:hive/hive.dart';

class AccountDao {
  Future<Account?> getAccount() async {
    try {
      Box<Account> box = await _open();
      return box.get("1");
    } catch (_) {
      return null;
    }
  }

  Future<Box<Account>> _open() async {
    try {
      return Hive.openBox<Account>(_key());
    } catch (e) {
      await Hive.deleteBoxFromDisk(_key());
      return Hive.openBox<Account>(_key());
    }
  }

  Future<void> save(Account account) async {
    var box = await _open();
    box.put("1", account);
  }

  Future<void> delete() async {
    var box = await _open();
    await box.clear();
  }

  String _key() => "account";
}
