// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'DiseasePattern.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class DiseasePatternAdapter extends TypeAdapter<DiseasePattern> {
  @override
  final int typeId = 28;

  @override
  DiseasePattern read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return DiseasePattern(
      animalUid: fields[1] as String,
      vaccine: fields[2] as String,
      initTime: fields[3] as int,
      endTime: fields[4] as int,
      note: fields[5] as String,
      fileUuids: (fields[6] as List).cast<String>(),
      symptoms: (fields[7] as List).cast<String>(),
      uid: fields[8] as String,
    );
  }

  @override
  void write(BinaryWriter writer, DiseasePattern obj) {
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
      ..write(obj.symptoms)
      ..writeByte(8)
      ..write(obj.uid);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DiseasePatternAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
