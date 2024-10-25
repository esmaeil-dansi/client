// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'Medication.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class MedicationAdapter extends TypeAdapter<Medication> {
  @override
  final int typeId = 25;

  @override
  Medication read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Medication(
      animalUid: fields[1] as String,
      medicine: fields[2] as String,
      initTime: fields[3] as int,
      oneTime: fields[8] as bool,
      note: fields[4] as String,
      fileUuids: (fields[6] as List?)?.cast<String>(),
      reminder: fields[7] as bool,
      uid: fields[12] as String,
      fileUuid: fields[13] as String?,
      type: fields[9] as PerType,
      delay: fields[10] as int,
      id: fields[14] as int,
      dosage: fields[11] as String,
    );
  }

  @override
  void write(BinaryWriter writer, Medication obj) {
    writer
      ..writeByte(13)
      ..writeByte(1)
      ..write(obj.animalUid)
      ..writeByte(2)
      ..write(obj.medicine)
      ..writeByte(3)
      ..write(obj.initTime)
      ..writeByte(4)
      ..write(obj.note)
      ..writeByte(6)
      ..write(obj.fileUuids)
      ..writeByte(7)
      ..write(obj.reminder)
      ..writeByte(8)
      ..write(obj.oneTime)
      ..writeByte(12)
      ..write(obj.uid)
      ..writeByte(9)
      ..write(obj.type)
      ..writeByte(10)
      ..write(obj.delay)
      ..writeByte(11)
      ..write(obj.dosage)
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
      other is MedicationAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Medication _$MedicationFromJson(Map<String, dynamic> json) => Medication(
      animalUid: json['animalUid'] as String,
      medicine: json['medicine'] as String,
      initTime: json['initTime'] as int,
      oneTime: json['oneTime'] as bool? ?? true,
      note: json['note'] as String? ?? "",
      reminder: json['reminder'] as bool? ?? true,
      uid: json['uid'] as String,
      fileUuid: json['fileUuid'] as String?,
      type: $enumDecodeNullable(_$PerTypeEnumMap, json['type']) ?? PerType.Day,
      delay: json['delay'] as int? ?? 0,
      id: json['id'] as int,
      dosage: json['dosage'] as String? ?? "",
    );

Map<String, dynamic> _$MedicationToJson(Medication instance) =>
    <String, dynamic>{
      'animalUid': instance.animalUid,
      'medicine': instance.medicine,
      'initTime': instance.initTime,
      'note': instance.note,
      'reminder': instance.reminder,
      'oneTime': instance.oneTime,
      'uid': instance.uid,
      'type': _$PerTypeEnumMap[instance.type]!,
      'delay': instance.delay,
      'dosage': instance.dosage,
      'fileUuid': instance.fileUuid,
      'id': instance.id,
    };

const _$PerTypeEnumMap = {
  PerType.Day: 'Day',
  PerType.MONTH: 'MONTH',
  PerType.WEEK: 'WEEK',
  PerType.YEAR: 'YEAR',
};
