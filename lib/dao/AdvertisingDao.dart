import 'package:dog_datting_client/db/AdminRequest.dart';
import 'package:dog_datting_client/db/Advertising.dart';
import 'package:hive/hive.dart';

class AdvertisingDao {
  Future<Box<Advertising>> _open() async {
    try {
      return Hive.openBox<Advertising>(_key());
    } catch (e) {
      await Hive.deleteBoxFromDisk(_key());
      return Hive.openBox<Advertising>(_key());
    }
  }

  Future<void> save(Advertising request) async {
    var box = await _open();
    if (request.isSeen == true || box.get(request.id) == null) {
      box.put(request.id, request);
    }
  }

  Stream<List<Advertising>> watch() async* {
    var box = await _open();

    yield box.values.where((element) => !element.isSeen).toList();

    yield* box.watch().map(
        (event) => box.values.where((element) => !element.isSeen).toList());
  }

  Future<void> delete(int id) async {
    var box = await _open();
    await box.delete(id);
  }

  String _key() => "advertising";
}
