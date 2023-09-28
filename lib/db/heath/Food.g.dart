// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'Food.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class FoodAdapter extends TypeAdapter<Food> {
  @override
  final int typeId = 35;

  @override
  Food read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Food(
      animalUid: fields[1] as String,
      foodName: fields[2] as String,
      initTime: fields[3] as int,
      note: fields[5] as String,
      fileUuids: (fields[6] as List?)?.cast<String>(),
      reminder: fields[7] as bool,
      uid: fields[8] as String,
      fileUuid: fields[13] as String?,
      onTime: fields[10] as bool,
      type: fields[9] as FoodType,
      amount: fields[12] as int,
      daily: (fields[11] as List).cast<TimeOfDay>(),
    );
  }

  @override
  void write(BinaryWriter writer, Food obj) {
    writer
      ..writeByte(12)
      ..writeByte(1)
      ..write(obj.animalUid)
      ..writeByte(2)
      ..write(obj.foodName)
      ..writeByte(3)
      ..write(obj.initTime)
      ..writeByte(5)
      ..write(obj.note)
      ..writeByte(6)
      ..write(obj.fileUuids)
      ..writeByte(7)
      ..write(obj.reminder)
      ..writeByte(8)
      ..write(obj.uid)
      ..writeByte(9)
      ..write(obj.type)
      ..writeByte(10)
      ..write(obj.onTime)
      ..writeByte(11)
      ..write(obj.daily)
      ..writeByte(12)
      ..write(obj.amount)
      ..writeByte(13)
      ..write(obj.fileUuid);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is FoodAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
