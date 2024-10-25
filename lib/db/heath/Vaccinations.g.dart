// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'Vaccinations.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class VaccinationsAdapter extends TypeAdapter<Vaccinations> {
  @override
  final int typeId = 27;

  @override
  Vaccinations read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Vaccinations(
      animalUid: fields[1] as String,
      vaccine: fields[2] as String,
      initTime: fields[3] as int,
      endTime: fields[4] as int,
      note: fields[5] as String,
      fileUuids: (fields[6] as List?)?.cast<String>(),
      fileUuid: fields[9] as String?,
      reminder: fields[7] as bool,
      id: fields[10] as int,
      uid: fields[8] as String,
    );
  }

  @override
  void write(BinaryWriter writer, Vaccinations obj) {
    writer
      ..writeByte(10)
      ..writeByte(1)
      ..write(obj.animalUid)
      ..writeByte(2)
      ..write(obj.vaccine)
      ..writeByte(3)
      ..write(obj.initTime)
      ..writeByte(4)
      ..write(obj.endTime)
      ..writeByte(5)
      ..write(obj.note)
      ..writeByte(6)
      ..write(obj.fileUuids)
      ..writeByte(7)
      ..write(obj.reminder)
      ..writeByte(8)
      ..write(obj.uid)
      ..writeByte(9)
      ..write(obj.fileUuid)
      ..writeByte(10)
      ..write(obj.id);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is VaccinationsAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Vaccinations _$VaccinationsFromJson(Map<String, dynamic> json) => Vaccinations(
      animalUid: json['animalUid'] as String,
      vaccine: json['vaccine'] as String,
      initTime: json['initTime'] as int,
      endTime: json['endTime'] as int,
      note: json['note'] as String? ?? "",
      fileUuid: json['fileUuid'] as String?,
      reminder: json['reminder'] as bool? ?? true,
      id: json['id'] as int,
      uid: json['uid'] as String,
    );

Map<String, dynamic> _$VaccinationsToJson(Vaccinations instance) =>
    <String, dynamic>{
      'animalUid': instance.animalUid,
      'vaccine': instance.vaccine,
      'initTime': instance.initTime,
      'endTime': instance.endTime,
      'note': instance.note,
      'reminder': instance.reminder,
      'uid': instance.uid,
      'fileUuid': instance.fileUuid,
      'id': instance.id,
    };
