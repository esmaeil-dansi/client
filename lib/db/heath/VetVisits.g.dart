// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'VetVisits.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class VetVisitsAdapter extends TypeAdapter<VetVisits> {
  @override
  final int typeId = 29;

  @override
  VetVisits read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return VetVisits(
      animalUid: fields[1] as String,
      vaccine: fields[2] as String,
      time: fields[3] as int,
      costs: fields[9] as double,
      location: fields[10] as Location,
      note: fields[5] as String,
      fileUuids: (fields[6] as List).cast<String>(),
      reminder: fields[7] as bool,
      uid: fields[8] as String,
      reason: fields[11] as String,
    );
  }

  @override
  void write(BinaryWriter writer, VetVisits obj) {
    writer
      ..writeByte(10)
      ..writeByte(1)
      ..write(obj.animalUid)
      ..writeByte(2)
      ..write(obj.vaccine)
      ..writeByte(3)
      ..write(obj.time)
      ..writeByte(5)
      ..write(obj.note)
      ..writeByte(6)
      ..write(obj.fileUuids)
      ..writeByte(7)
      ..write(obj.reminder)
      ..writeByte(8)
      ..write(obj.uid)
      ..writeByte(9)
      ..write(obj.costs)
      ..writeByte(11)
      ..write(obj.reason)
      ..writeByte(10)
      ..write(obj.location);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is VetVisitsAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
