import 'package:dog_datting_client/db/Doctor.dart';
import 'package:hive/hive.dart';

class DoctorDao {
  Future<List<Doctor>> getAll() async {
    Box<Doctor> box = await _open();
    return box.values.toList();
  }

  Future<Box<Doctor>> _open() async {
    try {
      return Hive.openBox<Doctor>(_key());
    } catch (e) {
      await Hive.deleteBoxFromDisk(_key());
      return Hive.openBox<Doctor>(_key());
    }
  }

  Future<void> delete(int id) async {
    var box = await _open();
    box.delete(id);
  }
  Future<void> save(Doctor doctor) async {
    var box = await _open();
    box.put(doctor.id, doctor);
  }

  Stream<List<Doctor>> watch() async* {
    var box = await _open();

    yield box.values.toList();

    yield* box.watch().map((event) => box.values.toList());
  }

  String _key() => "doctors_db";
}
