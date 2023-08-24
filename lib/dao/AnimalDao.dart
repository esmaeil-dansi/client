import 'package:dog_datting_client/db/Animal.dart';
import 'package:hive/hive.dart';

class AnimalDao {
  Future<List<Animal>> getAll() async {
    Box<Animal> box = await _open();
    return box.values.toList();
  }

  Future<Box<Animal>> _open() async {
    try {
      return Hive.openBox<Animal>(_key());
    } catch (e) {
      await Hive.deleteBoxFromDisk(_key());
      return Hive.openBox<Animal>(_key());
    }
  }

  Stream<List<Animal>> watchAll() async* {
    var box = await _open();

    yield box.values.toList();

    yield* box.watch().map((event) => box.values.toList());
  }

  Future<void> save(Animal animal) async {
    var box = await _open();
    box.put(animal.id, animal);
  }

  String _key() => "animals";
}
