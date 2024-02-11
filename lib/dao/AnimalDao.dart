import 'package:dog_datting_client/db/Animal.dart';
import 'package:hive/hive.dart';

class AnimalDao {
  Future<List<Animal>> getAllByOwner(String owner) async {
    Box<Animal> box = await _open();
    return box.values.where((element) => element.owner == owner).toList();
  }

  Future<Box<Animal>> _open() async {
    try {
      return Hive.openBox<Animal>(_key());
    } catch (e) {
      await Hive.deleteBoxFromDisk(_key());
      return Hive.openBox<Animal>(_key());
    }
  }

  Future<void> delete(Animal animal) async {
    var box = await _open();
    box.delete(animal.id > 0 ? animal.id : animal.uid);
  }

  Stream<List<Animal>> watchAllAnimal(String owner) async* {
    var box = await _open();

    yield sorted(
        box.values.where((element) => element.owner == owner).toList());

    yield* box.watch().map((event) =>
        sorted(box.values.where((element) => element.owner == owner).toList()));
  }

  List<Animal> sorted(List<Animal> a) {
    a.sort((a, b) => b.id - a.id);
    return a;
  }

  Future<void> save(Animal animal) async {
    var box = await _open();
    try {
      await box.delete(animal.uid);
    } catch (e) {
      print(e);
    }
    box.put(animal.id > 0 ? animal.id : animal.uid, animal);
  }

  String _key() => "animals";

  Future<Animal?> getAllById(int animalId) async {
    var box = await _open();
    box.get(animalId);
  }
}
