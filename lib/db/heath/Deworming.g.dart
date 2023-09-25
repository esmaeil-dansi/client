// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'Deworming.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class DewormingAdapter extends TypeAdapter<Deworming> {
  @override
  final int typeId = 30;

  @override
  Deworming read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Deworming(
      animalUid: fields[1] as String,
      preparation: fields[2] as String,
      initTime: fields[3] as int,
      type: fields[9] as PerType,
      note: fields[5] as String,
      fileUuids: (fields[6] as List).cast<String>(),
      duration: fields[10] as int,
      reminder: fields[7] as bool,
      uid: fields[8] as String,
    );
  }

  @override
  void write(BinaryWriter writer, Deworming obj) {
    writer
      ..writeByte(9)
      ..writeByte(1)
      ..write(obj.animalUid)
      ..writeByte(2)
      ..write(obj.preparation)
      ..writeByte(3)
      ..write(obj.initTime)
      ..writeByte(9)
      ..write(obj.type)
      ..writeByte(5)
      ..write(obj.note)
      ..writeByte(6)
      ..write(obj.fileUuids)
      ..writeByte(7)
      ..write(obj.reminder)
      ..writeByte(8)
      ..write(obj.uid)
      ..writeByte(10)
      ..write(obj.duration);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DewormingAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
