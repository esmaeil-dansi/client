// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'AnimalType.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class AnimalTypeAdapter extends TypeAdapter<AnimalType> {
  @override
  final int typeId = 3;

  @override
  AnimalType read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return AnimalType.CAT;
      case 1:
        return AnimalType.DOG;
      case 2:
        return AnimalType.HORSE;
      case 3:
        return AnimalType.OTHERS;
      default:
        return AnimalType.CAT;
    }
  }

  @override
  void write(BinaryWriter writer, AnimalType obj) {
    switch (obj) {
      case AnimalType.CAT:
        writer.writeByte(0);
        break;
      case AnimalType.DOG:
        writer.writeByte(1);
        break;
      case AnimalType.HORSE:
        writer.writeByte(2);
        break;
      case AnimalType.OTHERS:
        writer.writeByte(3);
        break;
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AnimalTypeAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
