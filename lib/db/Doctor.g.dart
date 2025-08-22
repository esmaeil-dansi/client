// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'Doctor.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class DoctorAdapter extends TypeAdapter<Doctor> {
  @override
  final int typeId = 6;

  @override
  Doctor read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Doctor(
      id: fields[0] as int,
      rate: fields[1] as int,
      description: fields[2] as String,
      avatarInfo: fields[5] as String,
      name: fields[4] as String,
      phoneNumber: fields[9] as String,
      locationDetails: fields[8] as String,
      ownerId: fields[3] as String,
      address: fields[10] as String,
      locationInfo: fields[7] as Location?,
      location: fields[6] as Location,
    );
  }

  @override
  void write(BinaryWriter writer, Doctor obj) {
    writer
      ..writeByte(11)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.rate)
      ..writeByte(2)
      ..write(obj.description)
      ..writeByte(4)
      ..write(obj.name)
      ..writeByte(5)
      ..write(obj.avatarInfo)
      ..writeByte(3)
      ..write(obj.ownerId)
      ..writeByte(6)
      ..write(obj.location)
      ..writeByte(7)
      ..write(obj.locationInfo)
      ..writeByte(8)
      ..write(obj.locationDetails)
      ..writeByte(9)
      ..write(obj.phoneNumber)
      ..writeByte(10)
      ..write(obj.address);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DoctorAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
