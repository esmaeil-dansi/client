// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'Post.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class PostAdapter extends TypeAdapter<Post> {
  @override
  final int typeId = 9;

  @override
  Post read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Post(
      ownerId: fields[0] as String,
      description: fields[1] as String,
      fileUuids: (fields[2] as List).cast<String>(),
      type: fields[4] as PostType,
      time: fields[5] as int,
      title: fields[10] as String,
      postId: fields[3] as int?,
      lat: fields[7] as double,
      lon: fields[9] as double,
      isFavorite: fields[6] as bool,
    );
  }

  @override
  void write(BinaryWriter writer, Post obj) {
    writer
      ..writeByte(10)
      ..writeByte(0)
      ..write(obj.ownerId)
      ..writeByte(1)
      ..write(obj.description)
      ..writeByte(2)
      ..write(obj.fileUuids)
      ..writeByte(3)
      ..write(obj.postId)
      ..writeByte(4)
      ..write(obj.type)
      ..writeByte(5)
      ..write(obj.time)
      ..writeByte(6)
      ..write(obj.isFavorite)
      ..writeByte(7)
      ..write(obj.lat)
      ..writeByte(9)
      ..write(obj.lon)
      ..writeByte(10)
      ..write(obj.title);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PostAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
