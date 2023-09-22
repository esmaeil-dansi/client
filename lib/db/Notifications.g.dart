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
      senderId: fields[0] as String,
      time: fields[5] as int,
      fileId: fields[2] as String,
      type: fields[4] as NotificationType,
      body: fields[1] as String,
      packetId: fields[7] as String,
      notificationId: fields[3] as int,
      location: fields[8] as Location?,
      isSeen: fields[6] as bool,
    );
  }

  @override
  void write(BinaryWriter writer, Notifications obj) {
    writer
      ..writeByte(9)
      ..writeByte(0)
      ..write(obj.senderId)
      ..writeByte(1)
      ..write(obj.body)
      ..writeByte(2)
      ..write(obj.fileId)
      ..writeByte(8)
      ..write(obj.location)
      ..writeByte(3)
      ..write(obj.notificationId)
      ..writeByte(4)
      ..write(obj.type)
      ..writeByte(5)
      ..write(obj.time)
      ..writeByte(6)
      ..write(obj.isSeen)
      ..writeByte(7)
      ..write(obj.packetId);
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
