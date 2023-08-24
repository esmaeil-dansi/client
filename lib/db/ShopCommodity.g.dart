// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ShopCommodity.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class ShopCommodityAdapter extends TypeAdapter<ShopCommodity> {
  @override
  final int typeId = 12;

  @override
  ShopCommodity read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return ShopCommodity(
      shopId: fields[0] as String,
      details: fields[1] as String,
      price: fields[2] as double,
      shopCommodityId: fields[3] as String,
      filesUuid: (fields[4] as List?)?.cast<String>(),
    );
  }

  @override
  void write(BinaryWriter writer, ShopCommodity obj) {
    writer
      ..writeByte(5)
      ..writeByte(0)
      ..write(obj.shopId)
      ..writeByte(1)
      ..write(obj.details)
      ..writeByte(2)
      ..write(obj.price)
      ..writeByte(3)
      ..write(obj.shopCommodityId)
      ..writeByte(4)
      ..write(obj.filesUuid);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ShopCommodityAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
