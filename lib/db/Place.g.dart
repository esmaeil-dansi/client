// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'Place.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class PlaceAdapter extends TypeAdapter<Place> {
  @override
  final int typeId = 24;

  @override
  Place read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Place(
      name: fields[1] as String,
      submitted: fields[2] as bool,
      owner: fields[3] as String,
      packetId: fields[9] as String,
      location: fields[4] as Location,
      address: fields[14] as String,
      fileUuids: (fields[5] as List).cast<String>(),
      rate: fields[6] as int,
      phone: fields[12] as String,
      type: (fields[11] as List).cast<PlaceType>(),
      locationInfo: fields[10] as Location?,
      description: fields[7] as String,
      requester: fields[13] as String,
      id: fields[8] as int,
    );
  }

  @override
  void write(BinaryWriter writer, Place obj) {
    writer
      ..writeByte(14)
      ..writeByte(1)
      ..write(obj.name)
      ..writeByte(2)
      ..write(obj.submitted)
      ..writeByte(3)
      ..write(obj.owner)
      ..writeByte(4)
      ..write(obj.location)
      ..writeByte(5)
      ..write(obj.fileUuids)
      ..writeByte(6)
      ..write(obj.rate)
      ..writeByte(7)
      ..write(obj.description)
      ..writeByte(8)
      ..write(obj.id)
      ..writeByte(9)
      ..write(obj.packetId)
      ..writeByte(10)
      ..write(obj.locationInfo)
      ..writeByte(11)
      ..write(obj.type)
      ..writeByte(12)
      ..write(obj.phone)
      ..writeByte(13)
      ..write(obj.requester)
      ..writeByte(14)
      ..write(obj.address);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PlaceAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
