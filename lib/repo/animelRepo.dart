import 'package:dog_datting_client/dao/AnimalDao.dart';
import 'package:dog_datting_client/dao/HeathDao.dart';
import 'package:dog_datting_client/db/Animal.dart';
import 'package:dog_datting_client/db/heath/Deworming.dart';
import 'package:dog_datting_client/db/heath/Diary.dart';
import 'package:dog_datting_client/db/heath/DiseasePattern.dart';
import 'package:dog_datting_client/db/heath/Food.dart';
import 'package:dog_datting_client/db/heath/Medication.dart';
import 'package:dog_datting_client/db/heath/TickProtection.dart';
import 'package:dog_datting_client/db/heath/Vaccinations.dart';
import 'package:dog_datting_client/db/heath/VetVisits.dart';
import 'package:dog_datting_client/db/heath/Weight.dart';
import 'package:dog_datting_client/models/Heath.dart';
import 'package:dog_datting_client/repo/AccountRepo.dart';
import 'package:dog_datting_client/repo/fileRepo.dart';
import 'package:dog_datting_client/services/fileService.dart';
import 'package:dog_datting_client/services/userService.dart';

import 'package:get_it/get_it.dart';

class AnimalRepo {
  final _animalDao = GetIt.I.get<AnimalDao>();
  final _accountRepo = GetIt.I.get<AccountRepo>();
  final _heathDao = GetIt.I.get<HeathDao>();
  final _userService = GetIt.I.get<UserService>();
  final _fileService = GetIt.I.get<FileService>();
  final _fileRepo = GetIt.I.get<FileRepo>();

  Stream<List<Animal>?> watchMyAnimal() =>
      _animalDao.watchAllAnimal(_accountRepo.currentUserId);

  void save(Animal animal) => _animalDao.save(animal);

  Stream<List<Animal>?> watchAllAnimal(String owner) =>
      _animalDao.watchAllAnimal(owner);

  Stream<List<Food>?> watchFood(String animalUid) =>
      _heathDao.watchFood(animalUid);

  Stream<List<Weight>?> watchWeight(String animalUid) =>
      _heathDao.watchWeight(animalUid);

  Stream<List<VetVisits>?> watchVetVisits(String animalUid) =>
      _heathDao.watchVetVisits(animalUid);

  Stream<List<Vaccinations>?> watchVaccinations(String animalUid) =>
      _heathDao.watchVaccinations(animalUid);

  Stream<List<TickProtection>?> watchTickProtection(String animalUid) =>
      _heathDao.watchTickProtection(animalUid);

  Stream<List<Medication>?> watchMedication(String animalUid) =>
      _heathDao.watchMedication(animalUid);

  Stream<List<DiseasePattern>?> watchDiseasePattern(String animalUid) =>
      _heathDao.watchDiseasePattern(animalUid);

  Stream<List<Deworming>?> watchDeworming(String animalUid) =>
      _heathDao.watchDeworming(animalUid);

  Stream<List<Diary>?> watchDairy(String animalUid) =>
      _heathDao.watchDairy(animalUid);

  Future<void> fetchHeath(String animalUid) async {
    var res = await _userService.fetchHeath(animalUid);
    if (res != null) {
      for (var element in res) {
        print(element.heath.body);
        try {
          switch (element.heath.type) {
            case HeathType.Weight:
              _heathDao.saveWeight(Weight.fromJson(element.heath.body)
                ..fileUuids = element.fileUuids);
              break;
            case HeathType.FOOD:
              _heathDao.saveFood(Food.fromJson(element.heath.body)
                ..fileUuids = element.fileUuids);
              break;
            case HeathType.VET_VISIT:
              _heathDao.saveVetVisits(VetVisits.fromJson(element.heath.body)
                ..fileUuids = element.fileUuids);
              break;
            case HeathType.Vaccinations:
              _heathDao.saveVaccinations(
                  Vaccinations.fromJson(element.heath.body)
                    ..fileUuids = element.fileUuids);
              break;
            case HeathType.TickProtection:
              _heathDao.saveTickProtection(
                  TickProtection.fromJson(element.heath.body)
                    ..fileUuids = element.fileUuids);
              break;
            case HeathType.DiseasePattern:
              _heathDao.saveDiseasePattern(
                  DiseasePattern.fromJson(element.heath.body)
                    ..fileUuids = element.fileUuids);
              break;
            case HeathType.Diary:
              _heathDao.saveDairy(Diary.fromJson(element.heath.body)
                ..fileUuids = element.fileUuids);
              break;
            case HeathType.Medication:
              _heathDao.saveMedication(Medication.fromJson(element.heath.body)
                ..fileUuids = element.fileUuids);
              break;
            case HeathType.Deworming:
              _heathDao.saveDeworming(Deworming.fromJson(element.heath.body)
                ..fileUuids = element.fileUuids);
              break;
          }
        } catch (e) {
          print(e);
        }
      }
    }
  }

  Future<void> addFood(Food food) async {
    String fileUuid = "";
    if (food.fileUuids != null && food.fileUuids!.isNotEmpty) {
      fileUuid = await _fileService.uploadPostFiles(food.fileUuids!) ?? "";
      for (var element in food.fileUuids!) {
        _fileRepo.saveLocalFile(element);
      }
    }
    if (await _userService.addHeath(
        Heath(type: HeathType.FOOD, body: food.toJson()),
        food.animalUid,
        fileUuid)) {
      _heathDao.saveFood(food);
    }
  }

  Future<void> addDairy(Diary d) async {
    String fileUuid = "";
    if (d.fileUuids != null && d.fileUuids!.isNotEmpty) {
      fileUuid = await _fileService.uploadPostFiles(d.fileUuids!) ?? "";
      for (var element in d.fileUuids!) {
        _fileRepo.saveLocalFile(element);
      }
    }
    if (await _userService.addHeath(
        Heath(type: HeathType.Diary, body: d.toJson()),
        d.animalUid,
        fileUuid)) {
      _heathDao.saveDairy(d);
    }
  }

  Future<void> addDeworming(Deworming d) async {
    String fileUuid = "";
    if (d.fileUuids != null && d.fileUuids!.isNotEmpty) {
      fileUuid = await _fileService.uploadPostFiles(d.fileUuids!) ?? "";
      for (var element in d.fileUuids!) {
        _fileRepo.saveLocalFile(element);
      }
    }
    if (await _userService.addHeath(
        Heath(type: HeathType.Deworming, body: d.toJson()),
        d.animalUid,
        fileUuid)) {
      _heathDao.saveDeworming(d);
    }
  }

  Future<void> addDiseasePattern(DiseasePattern d) async {
    String fileUuid = "";
    if (d.fileUuids != null && d.fileUuids!.isNotEmpty) {
      fileUuid = await _fileService.uploadPostFiles(d.fileUuids!) ?? "";
      for (var element in d.fileUuids!) {
        _fileRepo.saveLocalFile(element);
      }
    }
    if (await _userService.addHeath(
        Heath(type: HeathType.DiseasePattern, body: d.toJson()),
        d.animalUid,
        fileUuid)) {
      _heathDao.saveDiseasePattern(d);
    }
  }

  Future<void> addMedication(Medication d) async {
    String fileUuid = "";
    if (d.fileUuids != null && d.fileUuids!.isNotEmpty) {
      fileUuid = await _fileService.uploadPostFiles(d.fileUuids!) ?? "";
      for (var element in d.fileUuids!) {
        _fileRepo.saveLocalFile(element);
      }
    }
    if (await _userService.addHeath(
        Heath(type: HeathType.Medication, body: d.toJson()),
        d.animalUid,
        fileUuid)) {
      _heathDao.saveMedication(d);
    }
  }

  Future<void> addTickProtection(TickProtection d) async {
    String fileUuid = "";
    if (d.fileUuids != null && d.fileUuids!.isNotEmpty) {
      fileUuid = await _fileService.uploadPostFiles(d.fileUuids!) ?? "";
      for (var element in d.fileUuids!) {
        _fileRepo.saveLocalFile(element);
      }
    }
    if (await _userService.addHeath(
        Heath(type: HeathType.TickProtection, body: d.toJson()),
        d.animalUid,
        fileUuid)) {
      _heathDao.saveTickProtection(d);
    }
  }

  Future<void> addVaccinations(Vaccinations d) async {
    String fileUuid = "";
    if (d.fileUuids != null && d.fileUuids!.isNotEmpty) {
      fileUuid = await _fileService.uploadPostFiles(d.fileUuids!) ?? "";
      for (var element in d.fileUuids!) {
        _fileRepo.saveLocalFile(element);
      }
    }
    if (await _userService.addHeath(
        Heath(type: HeathType.Vaccinations, body: d.toJson()),
        d.animalUid,
        fileUuid)) {
      _heathDao.saveVaccinations(d);
    }
  }

  Future<void> addVetVisits(VetVisits d) async {
    String fileUuid = "";
    if (d.fileUuids != null && d.fileUuids!.isNotEmpty) {
      fileUuid = await _fileService.uploadPostFiles(d.fileUuids!) ?? "";
      for (var element in d.fileUuids!) {
        _fileRepo.saveLocalFile(element);
      }
    }
    if (await _userService.addHeath(
        Heath(type: HeathType.VET_VISIT, body: d.toJson()),
        d.animalUid,
        fileUuid)) {
      _heathDao.saveVetVisits(d);
    }
  }

  Future<void> addWeight(Weight d) async {
    String fileUuid = "";
    if (d.fileUuids != null && d.fileUuids!.isNotEmpty) {
      fileUuid = await _fileService.uploadPostFiles(d.fileUuids!) ?? "";
      for (var element in d.fileUuids!) {
        _fileRepo.saveLocalFile(element);
      }
    }
    d.fileUuid = fileUuid;
    if (await _userService.addHeath(
        Heath(type: HeathType.Weight, body: d.toJson()),
        d.animalUid,
        fileUuid)) {
      _heathDao.saveWeight(d);
    }
  }
}
