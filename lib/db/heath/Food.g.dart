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
      id: fields[14] as int,
      type: fields[9] as FoodType,
      amount: fields[12] as int,
      daily: (fields[11] as List).cast<TimeOfDay>(),
    );
  }

  @override
  void write(BinaryWriter writer, Food obj) {
    writer
      ..writeByte(13)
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
      ..write(obj.fileUuid)
      ..writeByte(14)
      ..write(obj.id);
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

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Food _$FoodFromJson(Map<String, dynamic> json) => Food(
      animalUid: json['animalUid'] as String,
      foodName: json['foodName'] as String,
      initTime: json['initTime'] as int,
      note: json['note'] as String? ?? "",
      reminder: json['reminder'] as bool? ?? true,
      uid: json['uid'] as String,
      fileUuid: json['fileUuid'] as String?,
      onTime: json['onTime'] as bool? ?? true,
      id: json['id'] as int,
      type: $enumDecodeNullable(_$FoodTypeEnumMap, json['type']) ??
          FoodType.Dry_Food,
      amount: json['amount'] as int? ?? 1,
      daily: (json['daily'] as List<dynamic>)
          .map((e) => TimeOfDay.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$FoodToJson(Food instance) => <String, dynamic>{
      'animalUid': instance.animalUid,
      'foodName': instance.foodName,
      'initTime': instance.initTime,
      'note': instance.note,
      'reminder': instance.reminder,
      'uid': instance.uid,
      'type': _$FoodTypeEnumMap[instance.type]!,
      'onTime': instance.onTime,
      'daily': instance.daily,
      'amount': instance.amount,
      'fileUuid': instance.fileUuid,
      'id': instance.id,
    };

const _$FoodTypeEnumMap = {
  FoodType.Dry_Food: 'Dry_Food',
  FoodType.Wet_Food: 'Wet_Food',
  FoodType.BARF: 'BARF',
  FoodType.Mixed_Food: 'Mixed_Food',
  FoodType.Bland_Diet: 'Bland_Diet',
  FoodType.Other_Food: 'Other_Food',
};
