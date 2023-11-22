// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'PlaceType.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class PlaceTypeAdapter extends TypeAdapter<PlaceType> {
  @override
  final int typeId = 100;

  @override
  PlaceType read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return PlaceType.ALL;
      case 1:
        return PlaceType.DOG;
      case 2:
        return PlaceType.CAT;
      case 3:
        return PlaceType.HORSE;
      case 4:
        return PlaceType.RABBIT;
      default:
        return PlaceType.ALL;
    }
  }

  @override
  void write(BinaryWriter writer, PlaceType obj) {
    switch (obj) {
      case PlaceType.ALL:
        writer.writeByte(0);
        break;
      case PlaceType.DOG:
        writer.writeByte(1);
        break;
      case PlaceType.CAT:
        writer.writeByte(2);
        break;
      case PlaceType.HORSE:
        writer.writeByte(3);
        break;
      case PlaceType.RABBIT:
        writer.writeByte(4);
        break;
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PlaceTypeAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
