// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'Weight.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class WeightAdapter extends TypeAdapter<Weight> {
  @override
  final int typeId = 32;

  @override
  Weight read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Weight(
      animalUid: fields[1] as String,
      weight: fields[2] as int,
      time: fields[3] as int,
      id: fields[10] as int,
      note: fields[5] as String,
      fileUuids: (fields[6] as List?)?.cast<String>(),
      fileUuid: fields[9] as String?,
      uid: fields[8] as String,
    );
  }

  @override
  void write(BinaryWriter writer, Weight obj) {
    writer
      ..writeByte(8)
      ..writeByte(1)
      ..write(obj.animalUid)
      ..writeByte(2)
      ..write(obj.weight)
      ..writeByte(3)
      ..write(obj.time)
      ..writeByte(5)
      ..write(obj.note)
      ..writeByte(6)
      ..write(obj.fileUuids)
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
      other is WeightAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Weight _$WeightFromJson(Map<String, dynamic> json) => Weight(
      animalUid: json['animalUid'] as String,
      weight: json['weight'] as int,
      time: json['time'] as int,
      id: json['id'] as int,
      note: json['note'] as String? ?? "",
      fileUuid: json['fileUuid'] as String?,
      uid: json['uid'] as String,
    );

Map<String, dynamic> _$WeightToJson(Weight instance) => <String, dynamic>{
      'animalUid': instance.animalUid,
      'weight': instance.weight,
      'time': instance.time,
      'note': instance.note,
      'uid': instance.uid,
      'fileUuid': instance.fileUuid,
      'id': instance.id,
    };
