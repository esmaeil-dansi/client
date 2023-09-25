import 'package:dog_datting_client/db/heath/Dairy.dart';
import 'package:dog_datting_client/db/heath/Deworming.dart';
import 'package:dog_datting_client/db/heath/DiseasePattern.dart';
import 'package:dog_datting_client/db/heath/Food.dart';
import 'package:dog_datting_client/db/heath/Medication.dart';
import 'package:dog_datting_client/db/heath/TickProtection.dart';
import 'package:dog_datting_client/db/heath/Vaccinations.dart';
import 'package:dog_datting_client/db/heath/VetVisits.dart';
import 'package:dog_datting_client/db/heath/Weight.dart';

import 'package:hive/hive.dart';

class HeathDao {
  String _foodKey(String id) => "food-$id";

  String _dairyKey(String id) => "dairy-$id";

  String _dewormingKey(String id) => "deworming-$id";

  String _diseasePatternKey(String id) => "diseasePattern-$id";

  String _medicationKey(String id) => "medication-$id";

  String _tickProtectionKey(String id) => "tickProtection-$id";

  String _vaccinationsKey(String id) => "vaccinations-$id";

  String _vetVisitsKey(String id) => "vetVisits-$id";

  String _weightKey(String id) => "weight-$id";

  Future<Box<Food>> _openFood(String animalUid) =>
      Hive.openBox<Food>(_foodKey(animalUid));

  Future<Box<Diary>> _openDairy(String animalUid) =>
      Hive.openBox<Diary>(_dairyKey(animalUid));

  Future<Box<Deworming>> _openDeworming(String animalUid) =>
      Hive.openBox<Deworming>(_dewormingKey(animalUid));

  Future<Box<DiseasePattern>> _openDiseasePattern(String animalUid) =>
      Hive.openBox<DiseasePattern>(_diseasePatternKey(animalUid));

  Future<Box<Medication>> _openMedication(String animalUid) =>
      Hive.openBox<Medication>(_medicationKey(animalUid));

  Future<Box<TickProtection>> _openTickProtection(String animalUid) =>
      Hive.openBox<TickProtection>(_tickProtectionKey(animalUid));

  Future<Box<Vaccinations>> _openVaccinations(String animalUid) =>
      Hive.openBox<Vaccinations>(_vaccinationsKey(animalUid));

  Future<Box<VetVisits>> _openVetVisits(String animalUid) =>
      Hive.openBox<VetVisits>(_vetVisitsKey(animalUid));

  Future<Box<Weight>> _openWeight(String animalUid) =>
      Hive.openBox<Weight>(_weightKey(animalUid));



  //Food
  Future<void> saveFood(Food food) async {
    var box = await _openFood(food.animalUid);
    box.put(food.uid, food);
  }

  Future<List<Food>?> getFood(String animalUid) async {
    var box = await _openFood(animalUid);
    return box.values.toList();
  }

  Stream<List<Food>?> watchFood(String animalUid) async* {
    var box = await _openFood(animalUid);
    yield box.values.toList();
    yield* box.watch().map((event) => box.values.toList());
  }

  Future<void> deleteFood(Food food) async {
    var box = await _openFood(food.animalUid);
    box.delete(food.uid);
  }

  //Dairy
  Future<void> saveDairy(Diary dairy) async {
    var box = await _openDairy(dairy.animalUid);
    box.put(dairy.uid, dairy);
  }

  Future<List<Diary>?> getDairy(String animalUid) async {
    var box = await _openDairy(animalUid);
    return box.values.toList();
  }

  Stream<List<Diary>?> watchDairy(String animalUid) async* {
    var box = await _openDairy(animalUid);
    yield box.values.toList();
    yield* box.watch().map((event) => box.values.toList());
  }

  Future<void> deleteDairy(Diary dairy) async {
    var box = await _openDairy(dairy.animalUid);
    box.delete(dairy.uid);
  }


  //Deworming
  Future<void> saveDeworming(Deworming deworming) async {
    var box = await _openDeworming(deworming.animalUid);
    box.put(deworming.uid, deworming);
  }

  Future<List<Deworming>?> getDeworming(String animalUid) async {
    var box = await _openDeworming(animalUid);
    return box.values.toList();
  }

  Stream<List<Deworming>?> watchDeworming(String animalUid) async* {
    var box = await _openDeworming(animalUid);
    yield box.values.toList();
    yield* box.watch().map((event) => box.values.toList());
  }

  Future<void> deleteDeworming(Deworming dairy) async {
    var box = await _openDeworming(dairy.animalUid);
    box.delete(dairy.uid);
  }

  //DiseasePattern

  Future<void> saveDiseasePattern(DiseasePattern d) async {
    var box = await _openDiseasePattern(d.animalUid);
    box.put(d.uid, d);
  }

  Future<List<DiseasePattern>?> getDiseasePattern(String animalUid) async {
    var box = await _openDiseasePattern(animalUid);
    return box.values.toList();
  }

  Stream<List<DiseasePattern>?> watchDiseasePattern(String animalUid) async* {
    var box = await _openDiseasePattern(animalUid);
    yield box.values.toList();
    yield* box.watch().map((event) => box.values.toList());
  }

  Future<void> deleteDiseasePattern(DiseasePattern d) async {
    var box = await _openDiseasePattern(d.animalUid);
    box.delete(d.uid);
  }

  // Medication
  Future<void> saveMedication(Medication d) async {
    var box = await _openMedication(d.animalUid);
    box.put(d.uid, d);
  }

  Future<List<Medication>?> getMedication(String animalUid) async {
    var box = await _openMedication(animalUid);
    return box.values.toList();
  }

  Stream<List<Medication>?> watchMedication(String animalUid) async* {
    var box = await _openMedication(animalUid);
    yield box.values.toList();
    yield* box.watch().map((event) => box.values.toList());
  }

  Future<void> deleteMedication(Medication d) async {
    var box = await _openMedication(d.animalUid);
    box.delete(d.uid);
  }

  //TickProtection

  Future<void> saveTickProtection(TickProtection d) async {
    var box = await _openTickProtection(d.animalUid);
    box.put(d.uid, d);
  }

  Future<List<TickProtection>?> getTickProtection(String animalUid) async {
    var box = await _openTickProtection(animalUid);
    return box.values.toList();
  }

  Stream<List<TickProtection>?> watchTickProtection(String animalUid) async* {
    var box = await _openTickProtection(animalUid);
    yield box.values.toList();
    yield* box.watch().map((event) => box.values.toList());
  }

  Future<void> deleteTickProtection(TickProtection d) async {
    var box = await _openTickProtection(d.animalUid);
    box.delete(d.uid);
  }

  //Vaccinations

  Future<void> saveVaccinations(Vaccinations d) async {
    var box = await _openVaccinations(d.animalUid);
    box.put(d.uid, d);
  }

  Future<List<Vaccinations>?> getVaccinations(String animalUid) async {
    var box = await _openVaccinations(animalUid);
    return box.values.toList();
  }

  Stream<List<Vaccinations>?> watchVaccinations(String animalUid) async* {
    var box = await _openVaccinations(animalUid);
    yield box.values.toList();
    yield* box.watch().map((event) => box.values.toList());
  }

  Future<void> deleteVaccinations(Vaccinations d) async {
    var box = await _openVaccinations(d.animalUid);
    box.delete(d.uid);
  }
  // VetVisits
  Future<void> saveVetVisits(VetVisits d) async {
    var box = await _openVetVisits(d.animalUid);
    box.put(d.uid, d);
  }

  Future<List<VetVisits>?> getVetVisits(String animalUid) async {
    var box = await _openVetVisits(animalUid);
    return box.values.toList();
  }

  Stream<List<VetVisits>?> watchVetVisits(String animalUid) async* {
    var box = await _openVetVisits(animalUid);
    yield box.values.toList();
    yield* box.watch().map((event) => box.values.toList());
  }

  Future<void> deleteVetVisits(VetVisits d) async {
    var box = await _openVetVisits(d.animalUid);
    box.delete(d.uid);
  }

  // Weight

  Future<void> saveWeight(Weight d) async {
    var box = await _openWeight(d.animalUid);
    box.put(d.uid, d);
  }

  Future<List<Weight>?> getWeight(String animalUid) async {
    var box = await _openWeight(animalUid);
    return box.values.toList();
  }

  Stream<List<Weight>?> watchWeight(String animalUid) async* {
    var box = await _openWeight(animalUid);
    yield box.values.toList();
    yield* box.watch().map((event) => box.values.toList());
  }

  Future<void> deleteWeight(Weight d) async {
    var box = await _openWeight(d.animalUid);
    box.delete(d.uid);
  }


}
