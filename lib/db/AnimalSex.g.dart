// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'AnimalSex.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class AnimalSexAdapter extends TypeAdapter<AnimalSex> {
  @override
  final int typeId = 19;

  @override
  AnimalSex read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return AnimalSex.Female;
      case 1:
        return AnimalSex.Male;
      default:
        return AnimalSex.Female;
    }
  }

  @override
  void write(BinaryWriter writer, AnimalSex obj) {
    switch (obj) {
      case AnimalSex.Female:
        writer.writeByte(0);
        break;
      case AnimalSex.Male:
        writer.writeByte(1);
        break;
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AnimalSexAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
