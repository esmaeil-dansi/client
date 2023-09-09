import 'package:dog_datting_client/dao/AnimalDao.dart';
import 'package:dog_datting_client/db/Animal.dart';
import 'package:dog_datting_client/repo/AccountRepo.dart';

import 'package:get_it/get_it.dart';

class AnimalRepo {
  final _animalDao = GetIt.I.get<AnimalDao>();
  final _accountRepo = GetIt.I.get<AccountRepo>();

  Stream<List<Animal>?> watchMyAnimal() =>
      _animalDao.watchAllAnimal(_accountRepo.currentUserId);

  void save(Animal animal) => _animalDao.save(animal);

  Stream<List<Animal>?> watchAllAnimal(String owner) =>
      _animalDao.watchAllAnimal(owner);
}
