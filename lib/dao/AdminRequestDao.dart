import 'package:dog_datting_client/db/AdminRequest.dart';
import 'package:hive/hive.dart';

class AdminRequestDao {
  Future<Box<AdminRequest>> _open() async {
    try {
      return Hive.openBox<AdminRequest>(_key());
    } catch (e) {
      await Hive.deleteBoxFromDisk(_key());
      return Hive.openBox<AdminRequest>(_key());
    }
  }

  Future<void> save(AdminRequest request) async {
    var box = await _open();
    box.put(request.id, request);
  }

  Stream<List<AdminRequest>> watch() async* {
    var box = await _open();

    yield box.values.toList();

    yield* box.watch().map((event) => box.values.toList());
  }

  Future<void> delete(int id) async {
    var box = await _open();
    await box.delete(id);
  }

  String _key() => "admin_request";
}
