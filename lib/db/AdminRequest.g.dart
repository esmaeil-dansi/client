// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'AdminRequest.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class AdminRequestAdapter extends TypeAdapter<AdminRequest> {
  @override
  final int typeId = 39;

  @override
  AdminRequest read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return AdminRequest(
      id: fields[0] as int,
      requester: fields[1] as String,
      time: fields[2] as int,
      place: fields[3] as Place?,
      shop: fields[4] as Shop?,
      doctor: fields[5] as Doctor?,
      type: fields[6] as AdminRequestType,
    );
  }

  @override
  void write(BinaryWriter writer, AdminRequest obj) {
    writer
      ..writeByte(7)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.requester)
      ..writeByte(2)
      ..write(obj.time)
      ..writeByte(3)
      ..write(obj.place)
      ..writeByte(4)
      ..write(obj.shop)
      ..writeByte(5)
      ..write(obj.doctor)
      ..writeByte(6)
      ..write(obj.type);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AdminRequestAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
