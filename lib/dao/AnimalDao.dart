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

  Future<void> delete(Animal animal) async {
    var box = await _open(animal.owner);
    box.delete(animal.id > 0 ? animal.id : animal.uid);
  }

  Stream<List<Animal>> watchAllAnimal(String owner) async* {
    var box = await _open(owner);

    yield sorted(box.values.toList());

    yield* box.watch().map((event) => sorted(box.values.toList()));
  }

  List<Animal> sorted(List<Animal> a) {
    a.sort((a, b) => b.id - a.id);
    return a;
  }

  Future<void> save(Animal animal) async {
    var box = await _open(animal.owner);
    try {
      await box.delete(animal.uid);
    } catch (e) {
      print(e);
    }
    box.put(animal.id > 0 ? animal.id : animal.uid, animal);
  }

  String _key(String owner) => "animals-$owner";
}
