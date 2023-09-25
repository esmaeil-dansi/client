// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'Dairy.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class DiaryAdapter extends TypeAdapter<Diary> {
  @override
  final int typeId = 34;

  @override
  Diary read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Diary(
      animalUid: fields[1] as String,
      title: fields[2] as String,
      initTime: fields[3] as int,
      note: fields[5] as String,
      fileUuids: (fields[6] as List).cast<String>(),
      uid: fields[8] as String,
    );
  }

  @override
  void write(BinaryWriter writer, Diary obj) {
    writer
      ..writeByte(6)
      ..writeByte(1)
      ..write(obj.animalUid)
      ..writeByte(2)
      ..write(obj.title)
      ..writeByte(3)
      ..write(obj.initTime)
      ..writeByte(5)
      ..write(obj.note)
      ..writeByte(6)
      ..write(obj.fileUuids)
      ..writeByte(8)
      ..write(obj.uid);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DiaryAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
