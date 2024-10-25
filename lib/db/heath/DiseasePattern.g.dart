// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'DiseasePattern.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class DiseasePatternAdapter extends TypeAdapter<DiseasePattern> {
  @override
  final int typeId = 28;

  @override
  DiseasePattern read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return DiseasePattern(
      animalUid: fields[1] as String,
      initTime: fields[3] as int,
      endTime: fields[4] as int,
      note: fields[5] as String,
      fileUuid: fields[9] as String?,
      fileUuids: (fields[6] as List?)?.cast<String>(),
      symptoms: (fields[7] as List).cast<String>(),
      id: fields[10] as int,
      uid: fields[8] as String,
    );
  }

  @override
  void write(BinaryWriter writer, DiseasePattern obj) {
    writer
      ..writeByte(9)
      ..writeByte(1)
      ..write(obj.animalUid)
      ..writeByte(3)
      ..write(obj.initTime)
      ..writeByte(4)
      ..write(obj.endTime)
      ..writeByte(5)
      ..write(obj.note)
      ..writeByte(6)
      ..write(obj.fileUuids)
      ..writeByte(7)
      ..write(obj.symptoms)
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
      other is DiseasePatternAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DiseasePattern _$DiseasePatternFromJson(Map<String, dynamic> json) =>
    DiseasePattern(
      animalUid: json['animalUid'] as String,
      initTime: json['initTime'] as int,
      endTime: json['endTime'] as int,
      note: json['note'] as String? ?? "",
      fileUuid: json['fileUuid'] as String?,
      symptoms:
          (json['symptoms'] as List<dynamic>).map((e) => e as String).toList(),
      id: json['id'] as int,
      uid: json['uid'] as String,
    );

Map<String, dynamic> _$DiseasePatternToJson(DiseasePattern instance) =>
    <String, dynamic>{
      'animalUid': instance.animalUid,
      'initTime': instance.initTime,
      'endTime': instance.endTime,
      'note': instance.note,
      'symptoms': instance.symptoms,
      'uid': instance.uid,
      'fileUuid': instance.fileUuid,
      'id': instance.id,
    };
