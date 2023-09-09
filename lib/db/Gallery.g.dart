// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'Gallery.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class GalleryAdapter extends TypeAdapter<Gallery> {
  @override
  final int typeId = 22;

  @override
  Gallery read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Gallery(
      ownerId: fields[4] as String,
      id: fields[6] as int,
      fileInfo: fields[1] as String,
      time: fields[5] as int,
      comment: fields[2] as String,
      likedId: (fields[3] as List).cast<String>(),
    );
  }

  @override
  void write(BinaryWriter writer, Gallery obj) {
    writer
      ..writeByte(6)
      ..writeByte(1)
      ..write(obj.fileInfo)
      ..writeByte(2)
      ..write(obj.comment)
      ..writeByte(3)
      ..write(obj.likedId)
      ..writeByte(4)
      ..write(obj.ownerId)
      ..writeByte(5)
      ..write(obj.time)
      ..writeByte(6)
      ..write(obj.id);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is GalleryAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
