// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'Vaccinations.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class VaccinationsAdapter extends TypeAdapter<Vaccinations> {
  @override
  final int typeId = 27;

  @override
  Vaccinations read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Vaccinations(
      animalUid: fields[1] as String,
      vaccine: fields[2] as String,
      initTime: fields[3] as int,
      endTime: fields[4] as int,
      note: fields[5] as String,
      fileUuids: (fields[6] as List).cast<String>(),
      reminder: fields[7] as bool,
      uid: fields[8] as String,
    );
  }

  @override
  void write(BinaryWriter writer, Vaccinations obj) {
    writer
      ..writeByte(8)
      ..writeByte(1)
      ..write(obj.animalUid)
      ..writeByte(2)
      ..write(obj.vaccine)
      ..writeByte(3)
      ..write(obj.initTime)
      ..writeByte(4)
      ..write(obj.endTime)
      ..writeByte(5)
      ..write(obj.note)
      ..writeByte(6)
      ..write(obj.fileUuids)
      ..writeByte(7)
      ..write(obj.reminder)
      ..writeByte(8)
      ..write(obj.uid);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is VaccinationsAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
