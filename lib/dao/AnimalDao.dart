import 'package:dog_datting_client/db/Animal.dart';
import 'package:hive/hive.dart';

class AnimalDao {
  Future<List<Animal>> getAllByOwner(String owner) async {
    Box<Animal> box = await _open(owner);
    return box.values.toList();
  }

  Future<Box<Animal>> _open(String owner) async {
    try {
      return Hive.openBox<Animal>(_key(owner));
    } catch (e) {
      await Hive.deleteBoxFromDisk(_key(owner));
      return Hive.openBox<Animal>(_key(owner));
    }
  }

  Stream<List<Animal>> watchAllAnimal(String owner) async* {
    var box = await _open(owner);

    yield box.values.toList();

    yield* box.watch().map((event) => box.values.toList());
  }

  Future<void> save(Animal animal) async {
    var box = await _open(animal.owner);
    box.put(animal.id > 0 ? animal.id : animal.uid, animal);
  }

  String _key(String owner) => "animals-$owner";
}
