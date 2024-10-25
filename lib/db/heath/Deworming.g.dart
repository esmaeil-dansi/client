// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'Deworming.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class DewormingAdapter extends TypeAdapter<Deworming> {
  @override
  final int typeId = 30;

  @override
  Deworming read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Deworming(
      animalUid: fields[1] as String,
      preparation: fields[2] as String,
      initTime: fields[3] as int,
      type: fields[9] as PerType,
      note: fields[5] as String,
      fileUuid: fields[11] as String?,
      fileUuids: (fields[6] as List?)?.cast<String>(),
      duration: fields[10] as int,
      reminder: fields[7] as bool,
      id: fields[12] as int,
      uid: fields[8] as String,
    );
  }

  @override
  void write(BinaryWriter writer, Deworming obj) {
    writer
      ..writeByte(11)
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
      ..write(obj.duration)
      ..writeByte(11)
      ..write(obj.fileUuid)
      ..writeByte(12)
      ..write(obj.id);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DewormingAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Deworming _$DewormingFromJson(Map<String, dynamic> json) => Deworming(
      animalUid: json['animalUid'] as String,
      preparation: json['preparation'] as String,
      initTime: json['initTime'] as int,
      type:
          $enumDecodeNullable(_$PerTypeEnumMap, json['type']) ?? PerType.MONTH,
      note: json['note'] as String? ?? "",
      fileUuid: json['fileUuid'] as String?,
      duration: json['duration'] as int,
      reminder: json['reminder'] as bool? ?? true,
      id: json['id'] as int,
      uid: json['uid'] as String,
    );

Map<String, dynamic> _$DewormingToJson(Deworming instance) => <String, dynamic>{
      'animalUid': instance.animalUid,
      'preparation': instance.preparation,
      'initTime': instance.initTime,
      'type': _$PerTypeEnumMap[instance.type]!,
      'note': instance.note,
      'reminder': instance.reminder,
      'uid': instance.uid,
      'duration': instance.duration,
      'fileUuid': instance.fileUuid,
      'id': instance.id,
    };

const _$PerTypeEnumMap = {
  PerType.Day: 'Day',
  PerType.MONTH: 'MONTH',
  PerType.WEEK: 'WEEK',
  PerType.YEAR: 'YEAR',
};
