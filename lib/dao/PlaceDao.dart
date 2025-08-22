import 'package:dog_datting_client/db/Place.dart';
import 'package:hive/hive.dart';

class PlaceDao {
  String _key() => "places";

  Future<Box<Place>> _open() async {
    try {
      return Hive.openBox<Place>(_key());
    } catch (e) {
      await Hive.deleteBoxFromDisk(_key());
      return Hive.openBox<Place>(_key());
    }
  }

  Future<void> save(Place place) async {
    var box = await _open();
    if (place.packetId.isNotEmpty) await box.delete(place.packetId);
    box.put(place.id > 0 ? place.id.toString() : place.packetId, place);
  }

  Future<void> delete(int id) async {
    var box = await _open();
    box.delete(id.toString());
  }

  Stream<List<Place>> watchAll() async* {
    var box = await _open();
    yield _sort(box.values.toList());
    yield* box.watch().map((event) => _sort(box.values.toList()));
  }

  List<Place> _sort(List<Place> li) => li..sort((a, b) => b.id - a.id);
}
