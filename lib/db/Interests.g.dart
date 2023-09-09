// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'Interests.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class InterestsAdapter extends TypeAdapter<Interests> {
  @override
  final int typeId = 23;

  @override
  Interests read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Interests(
      name: fields[1] as String,
      id: fields[2] as int,
    );
  }

  @override
  void write(BinaryWriter writer, Interests obj) {
    writer
      ..writeByte(2)
      ..writeByte(1)
      ..write(obj.name)
      ..writeByte(2)
      ..write(obj.id);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is InterestsAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
