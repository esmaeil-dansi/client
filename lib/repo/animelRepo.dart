import 'package:dog_datting_client/dao/AnimalDao.dart';
import 'package:dog_datting_client/db/Animal.dart';

import 'package:get_it/get_it.dart';

class AnimalRepo {
  var _animalDao = GetIt.I.get<AnimalDao>();

  Stream<List<Animal>> watchAnimal() => _animalDao.watchAll();
}
