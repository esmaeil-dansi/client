// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'VetVisits.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class VetVisitsAdapter extends TypeAdapter<VetVisits> {
  @override
  final int typeId = 29;

  @override
  VetVisits read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return VetVisits(
      animalUid: fields[1] as String,
      vaccine: fields[2] as String,
      time: fields[3] as int,
      id: fields[13] as int,
      costs: fields[9] as double,
      location: fields[10] as Location,
      note: fields[5] as String,
      fileUuids: (fields[6] as List?)?.cast<String>(),
      fileUuid: fields[12] as String?,
      reminder: fields[7] as bool,
      uid: fields[8] as String,
      reason: fields[11] as String,
    );
  }

  @override
  void write(BinaryWriter writer, VetVisits obj) {
    writer
      ..writeByte(12)
      ..writeByte(1)
      ..write(obj.animalUid)
      ..writeByte(2)
      ..write(obj.vaccine)
      ..writeByte(3)
      ..write(obj.time)
      ..writeByte(5)
      ..write(obj.note)
      ..writeByte(6)
      ..write(obj.fileUuids)
      ..writeByte(7)
      ..write(obj.reminder)
      ..writeByte(8)
      ..write(obj.uid)
      ..writeByte(9)
      ..write(obj.costs)
      ..writeByte(11)
      ..write(obj.reason)
      ..writeByte(10)
      ..write(obj.location)
      ..writeByte(12)
      ..write(obj.fileUuid)
      ..writeByte(13)
      ..write(obj.id);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is VetVisitsAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

VetVisits _$VetVisitsFromJson(Map<String, dynamic> json) => VetVisits(
      animalUid: json['animalUid'] as String,
      vaccine: json['vaccine'] as String,
      time: json['time'] as int,
      id: json['id'] as int,
      costs: (json['costs'] as num?)?.toDouble() ?? 0.0,
      location: Location.fromJson(json['location'] as Map<String, dynamic>),
      note: json['note'] as String? ?? "",
      fileUuid: json['fileUuid'] as String?,
      reminder: json['reminder'] as bool? ?? true,
      uid: json['uid'] as String,
      reason: json['reason'] as String? ?? "",
    );

Map<String, dynamic> _$VetVisitsToJson(VetVisits instance) => <String, dynamic>{
      'animalUid': instance.animalUid,
      'vaccine': instance.vaccine,
      'time': instance.time,
      'note': instance.note,
      'reminder': instance.reminder,
      'uid': instance.uid,
      'costs': instance.costs,
      'reason': instance.reason,
      'location': instance.location,
      'fileUuid': instance.fileUuid,
      'id': instance.id,
    };
