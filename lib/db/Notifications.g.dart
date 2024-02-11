// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'Notifications.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class NotificationsAdapter extends TypeAdapter<Notifications> {
  @override
  final int typeId = 20;

  @override
  Notifications read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Notifications(
      id: fields[4] as int,
      postId: fields[0] as int,
      placeId: fields[1] as int,
      isSeen: fields[6] as bool,
      animalId: fields[7] as int,
      time: fields[5] as int,
      type: fields[3] as NotificationType,
    );
  }

  @override
  void write(BinaryWriter writer, Notifications obj) {
    writer
      ..writeByte(7)
      ..writeByte(4)
      ..write(obj.id)
      ..writeByte(0)
      ..write(obj.postId)
      ..writeByte(1)
      ..write(obj.placeId)
      ..writeByte(3)
      ..write(obj.type)
      ..writeByte(5)
      ..write(obj.time)
      ..writeByte(6)
      ..write(obj.isSeen)
      ..writeByte(7)
      ..write(obj.animalId);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is NotificationsAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
