// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'Settings.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class SettingsAdapter extends TypeAdapter<Settings> {
  @override
  final int typeId = 40;

  @override
  Settings read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Settings(
      showAd: fields[0] as bool,
      adLoadingTimer: fields[1] as int,
      bannerId: fields[3] as String,
      openAppId: fields[2] as String,
    );
  }

  @override
  void write(BinaryWriter writer, Settings obj) {
    writer
      ..writeByte(4)
      ..writeByte(0)
      ..write(obj.showAd)
      ..writeByte(1)
      ..write(obj.adLoadingTimer)
      ..writeByte(2)
      ..write(obj.openAppId)
      ..writeByte(3)
      ..write(obj.bannerId);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SettingsAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Settings _$SettingsFromJson(Map<String, dynamic> json) => Settings(
      showAd: json['showAd'] as bool? ?? true,
      adLoadingTimer: json['adLoadingTimer'] as int? ?? 10,
      bannerId: json['bannerId'] as String? ?? "",
      openAppId: json['openAppId'] as String? ?? "",
    );

Map<String, dynamic> _$SettingsToJson(Settings instance) => <String, dynamic>{
      'showAd': instance.showAd,
      'adLoadingTimer': instance.adLoadingTimer,
      'openAppId': instance.openAppId,
      'bannerId': instance.bannerId,
    };
