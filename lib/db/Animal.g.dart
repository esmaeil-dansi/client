// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'Animal.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class AnimalAdapter extends TypeAdapter<Animal> {
  @override
  final int typeId = 2;

  @override
  Animal read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Animal(
      id: fields[0] as int,
      name: fields[1] as String,
      type: fields[2] as AnimalType,
      owner: fields[8] as String,
      breed: fields[3] as String,
      birthDay: fields[4] as int,
      death: fields[9] as int,
      uid: fields[13] as String,
      neutered: fields[11] as bool,
      avatarId: fields[6] as String,
      passed: fields[10] as bool,
      description: fields[7] as String,
      lose: fields[12] as bool,
      sex: fields[5] as AnimalSex,
    );
  }

  @override
  void write(BinaryWriter writer, Animal obj) {
    writer
      ..writeByte(14)
      ..writeByte(8)
      ..write(obj.owner)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(13)
      ..write(obj.uid)
      ..writeByte(1)
      ..write(obj.name)
      ..writeByte(2)
      ..write(obj.type)
      ..writeByte(3)
      ..write(obj.breed)
      ..writeByte(4)
      ..write(obj.birthDay)
      ..writeByte(5)
      ..write(obj.sex)
      ..writeByte(6)
      ..write(obj.avatarId)
      ..writeByte(7)
      ..write(obj.description)
      ..writeByte(10)
      ..write(obj.passed)
      ..writeByte(9)
      ..write(obj.death)
      ..writeByte(11)
      ..write(obj.neutered)
      ..writeByte(12)
      ..write(obj.lose);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AnimalAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
