// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'PostType.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class PostTypeAdapter extends TypeAdapter<PostType> {
  @override
  final int typeId = 10;

  @override
  PostType read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return PostType.LOSED;
      case 1:
        return PostType.DENGER;
      case 2:
        return PostType.PAIRING;
      case 3:
        return PostType.BAY;
      case 4:
        return PostType.SALE;
      case 5:
        return PostType.MAINTENANCE;
      default:
        return PostType.LOSED;
    }
  }

  @override
  void write(BinaryWriter writer, PostType obj) {
    switch (obj) {
      case PostType.LOSED:
        writer.writeByte(0);
        break;
      case PostType.DENGER:
        writer.writeByte(1);
        break;
      case PostType.PAIRING:
        writer.writeByte(2);
        break;
      case PostType.BAY:
        writer.writeByte(3);
        break;
      case PostType.SALE:
        writer.writeByte(4);
        break;
      case PostType.MAINTENANCE:
        writer.writeByte(5);
        break;
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PostTypeAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
