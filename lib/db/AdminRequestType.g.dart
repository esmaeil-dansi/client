// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'AdminRequestType.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class AdminRequestTypeAdapter extends TypeAdapter<AdminRequestType> {
  @override
  final int typeId = 41;

  @override
  AdminRequestType read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return AdminRequestType.PLACE;
      case 1:
        return AdminRequestType.SHOP;
      case 2:
        return AdminRequestType.DOCTOR;
      default:
        return AdminRequestType.PLACE;
    }
  }

  @override
  void write(BinaryWriter writer, AdminRequestType obj) {
    switch (obj) {
      case AdminRequestType.PLACE:
        writer.writeByte(0);
        break;
      case AdminRequestType.SHOP:
        writer.writeByte(1);
        break;
      case AdminRequestType.DOCTOR:
        writer.writeByte(2);
        break;
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AdminRequestTypeAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
