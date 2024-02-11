// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'NotificationType.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class NotificationTypeAdapter extends TypeAdapter<NotificationType> {
  @override
  final int typeId = 21;

  @override
  NotificationType read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return NotificationType.NEWS;
      case 1:
        return NotificationType.WARNING;
      case 2:
        return NotificationType.LOSE;
      case 3:
        return NotificationType.LOST_ANIMAL;
      default:
        return NotificationType.NEWS;
    }
  }

  @override
  void write(BinaryWriter writer, NotificationType obj) {
    switch (obj) {
      case NotificationType.NEWS:
        writer.writeByte(0);
        break;
      case NotificationType.WARNING:
        writer.writeByte(1);
        break;
      case NotificationType.LOSE:
        writer.writeByte(2);
        break;
      case NotificationType.LOST_ANIMAL:
        writer.writeByte(3);
        break;
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is NotificationTypeAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
