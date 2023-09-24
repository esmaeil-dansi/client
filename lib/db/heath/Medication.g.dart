// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'Medication.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class MedicationAdapter extends TypeAdapter<Medication> {
  @override
  final int typeId = 25;

  @override
  Medication read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Medication(
      animalUid: fields[1] as String,
      medicine: fields[2] as String,
      initTime: fields[3] as int,
      oneTime: fields[8] as bool,
      note: fields[4] as String,
      fileUuids: (fields[6] as List).cast<String>(),
      reminder: fields[7] as bool,
      uid: fields[12] as String,
      type: fields[9] as PerType,
      delay: fields[10] as int,
      dosage: fields[11] as String,
    );
  }

  @override
  void write(BinaryWriter writer, Medication obj) {
    writer
      ..writeByte(11)
      ..writeByte(1)
      ..write(obj.animalUid)
      ..writeByte(2)
      ..write(obj.medicine)
      ..writeByte(3)
      ..write(obj.initTime)
      ..writeByte(4)
      ..write(obj.note)
      ..writeByte(6)
      ..write(obj.fileUuids)
      ..writeByte(7)
      ..write(obj.reminder)
      ..writeByte(8)
      ..write(obj.oneTime)
      ..writeByte(12)
      ..write(obj.uid)
      ..writeByte(9)
      ..write(obj.type)
      ..writeByte(10)
      ..write(obj.delay)
      ..writeByte(11)
      ..write(obj.dosage);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MedicationAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
