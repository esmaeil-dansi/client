// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'TickProtection.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class TickProtectionAdapter extends TypeAdapter<TickProtection> {
  @override
  final int typeId = 33;

  @override
  TickProtection read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return TickProtection(
      animalUid: fields[1] as String,
      preparation: fields[2] as String,
      initTime: fields[3] as int,
      id: fields[11] as int,
      type: fields[9] as PerType,
      note: fields[5] as String,
      fileUuids: (fields[6] as List?)?.cast<String>(),
      fileUuid: fields[10] as String?,
      reminder: fields[7] as bool,
      uid: fields[8] as String,
    );
  }

  @override
  void write(BinaryWriter writer, TickProtection obj) {
    writer
      ..writeByte(10)
      ..writeByte(1)
      ..write(obj.animalUid)
      ..writeByte(2)
      ..write(obj.preparation)
      ..writeByte(3)
      ..write(obj.initTime)
      ..writeByte(9)
      ..write(obj.type)
      ..writeByte(5)
      ..write(obj.note)
      ..writeByte(6)
      ..write(obj.fileUuids)
      ..writeByte(7)
      ..write(obj.reminder)
      ..writeByte(8)
      ..write(obj.uid)
      ..writeByte(10)
      ..write(obj.fileUuid)
      ..writeByte(11)
      ..write(obj.id);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is TickProtectionAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TickProtection _$TickProtectionFromJson(Map<String, dynamic> json) =>
    TickProtection(
      animalUid: json['animalUid'] as String,
      preparation: json['preparation'] as String,
      initTime: json['initTime'] as int,
      id: json['id'] as int,
      type:
          $enumDecodeNullable(_$PerTypeEnumMap, json['type']) ?? PerType.MONTH,
      note: json['note'] as String? ?? "",
      fileUuid: json['fileUuid'] as String?,
      reminder: json['reminder'] as bool? ?? true,
      uid: json['uid'] as String,
    );

Map<String, dynamic> _$TickProtectionToJson(TickProtection instance) =>
    <String, dynamic>{
      'animalUid': instance.animalUid,
      'preparation': instance.preparation,
      'initTime': instance.initTime,
      'type': _$PerTypeEnumMap[instance.type]!,
      'note': instance.note,
      'reminder': instance.reminder,
      'uid': instance.uid,
      'fileUuid': instance.fileUuid,
      'id': instance.id,
    };

const _$PerTypeEnumMap = {
  PerType.Day: 'Day',
  PerType.MONTH: 'MONTH',
  PerType.WEEK: 'WEEK',
  PerType.YEAR: 'YEAR',
};
