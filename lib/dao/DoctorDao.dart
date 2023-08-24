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

  Stream<List<Doctor>> watch() async* {
    var box = await _open();

    yield box.values.toList();

    yield [
      Doctor(
          id: "1",
          rate: 4.8,
          description: "description",
          info: "info",
          avatarId:
              "https://w7.pngwing.com/pngs/465/542/png-transparent-a-dog-with-a-stethoscope-dog-doctor-lovely-the-dog.png",
          name: "alice"),
      Doctor(
          id: "3",
          rate: 4,
          description: "description",
          info: "info",
          avatarId:
              "https://img.freepik.com/free-photo/veterinarian-checking-dog-medium-shot_23-2149143871.jpg",
          name: "alice"),
      Doctor(
          id: "4",
          rate: 3,
          description: "description",
          info: "info",
          avatarId:
              "https://5.imimg.com/data5/BX/KU/ML/SELLER-6134433/veterinary-doctor-500x500.jpg",
          name: "bob")
    ];

    yield* box.watch().map((event) => box.values.toList());
  }

  String _key() => "doctors";
}
