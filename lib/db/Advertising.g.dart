// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'Advertising.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class AdvertisingAdapter extends TypeAdapter<Advertising> {
  @override
  final int typeId = 37;

  @override
  Advertising read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Advertising(
      id: fields[0] as int,
      title: fields[1] as String,
      description: fields[2] as String,
      isSeen: fields[3] as bool,
      fileUuid: fields[4] as String,
    );
  }

  @override
  void write(BinaryWriter writer, Advertising obj) {
    writer
      ..writeByte(5)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.title)
      ..writeByte(2)
      ..write(obj.description)
      ..writeByte(3)
      ..write(obj.isSeen)
      ..writeByte(4)
      ..write(obj.fileUuid);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AdvertisingAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Advertising _$AdvertisingFromJson(Map<String, dynamic> json) => Advertising(
      id: json['id'] as int? ?? 0,
      title: json['title'] as String? ?? "",
      description: json['description'] as String? ?? "",
      fileUuid: json['fileUuid'] as String? ?? "",
    );

Map<String, dynamic> _$AdvertisingToJson(Advertising instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'description': instance.description,
      'fileUuid': instance.fileUuid,
    };
