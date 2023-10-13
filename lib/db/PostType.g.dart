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
        return PostType.LOST;
      case 1:
        return PostType.DANGER;
      case 2:
        return PostType.DATING;
      case 3:
        return PostType.BAY;
      case 4:
        return PostType.SALE;
      default:
        return PostType.LOST;
    }
  }

  @override
  void write(BinaryWriter writer, PostType obj) {
    switch (obj) {
      case PostType.LOST:
        writer.writeByte(0);
        break;
      case PostType.DANGER:
        writer.writeByte(1);
        break;
      case PostType.DATING:
        writer.writeByte(2);
        break;
      case PostType.BAY:
        writer.writeByte(3);
        break;
      case PostType.SALE:
        writer.writeByte(4);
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
