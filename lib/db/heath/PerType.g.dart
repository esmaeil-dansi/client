// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'PerType.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class PerTypeAdapter extends TypeAdapter<PerType> {
  @override
  final int typeId = 26;

  @override
  PerType read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return PerType.Day;
      case 1:
        return PerType.MONTH;
      case 2:
        return PerType.WEEK;
      case 3:
        return PerType.YEAR;
      default:
        return PerType.Day;
    }
  }

  @override
  void write(BinaryWriter writer, PerType obj) {
    switch (obj) {
      case PerType.Day:
        writer.writeByte(0);
        break;
      case PerType.MONTH:
        writer.writeByte(1);
        break;
      case PerType.WEEK:
        writer.writeByte(2);
        break;
      case PerType.YEAR:
        writer.writeByte(3);
        break;
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PerTypeAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
