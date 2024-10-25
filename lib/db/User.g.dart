// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'User.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class UserAdapter extends TypeAdapter<User> {
  @override
  final int typeId = 13;

  @override
  User read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return User(
      userId: fields[0] as String,
      name: fields[1] as String?,
      username: fields[7] as String,
      mate: fields[8] as bool,
      casually: (fields[12] as List?)?.cast<AnimalType>(),
      certified: (fields[11] as List?)?.cast<AnimalType>(),
      walk: fields[9] as bool,
      playingPartner: fields[10] as bool,
      myFriend: fields[2] as bool?,
      info: fields[3] as String?,
      lastUpdateTime: fields[6] as int?,
      blocked: (fields[13] as List?)?.cast<String>(),
      interests: (fields[5] as List?)?.cast<String>(),
    );
  }

  @override
  void write(BinaryWriter writer, User obj) {
    writer
      ..writeByte(13)
      ..writeByte(0)
      ..write(obj.userId)
      ..writeByte(1)
      ..write(obj.name)
      ..writeByte(2)
      ..write(obj.myFriend)
      ..writeByte(3)
      ..write(obj.info)
      ..writeByte(5)
      ..write(obj.interests)
      ..writeByte(6)
      ..write(obj.lastUpdateTime)
      ..writeByte(7)
      ..write(obj.username)
      ..writeByte(8)
      ..write(obj.mate)
      ..writeByte(9)
      ..write(obj.walk)
      ..writeByte(10)
      ..write(obj.playingPartner)
      ..writeByte(11)
      ..write(obj.certified)
      ..writeByte(12)
      ..write(obj.casually)
      ..writeByte(13)
      ..write(obj.blocked);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is UserAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
