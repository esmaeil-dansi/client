// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'FoodType.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class FoodTypeAdapter extends TypeAdapter<FoodType> {
  @override
  final int typeId = 31;

  @override
  FoodType read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return FoodType.Dry_Food;
      case 1:
        return FoodType.Wet_Food;
      case 2:
        return FoodType.BARF;
      case 3:
        return FoodType.Mixed_Food;
      case 4:
        return FoodType.Bland_Diet;
      case 5:
        return FoodType.Other_Food;
      default:
        return FoodType.Dry_Food;
    }
  }

  @override
  void write(BinaryWriter writer, FoodType obj) {
    switch (obj) {
      case FoodType.Dry_Food:
        writer.writeByte(0);
        break;
      case FoodType.Wet_Food:
        writer.writeByte(1);
        break;
      case FoodType.BARF:
        writer.writeByte(2);
        break;
      case FoodType.Mixed_Food:
        writer.writeByte(3);
        break;
      case FoodType.Bland_Diet:
        writer.writeByte(4);
        break;
      case FoodType.Other_Food:
        writer.writeByte(5);
        break;
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is FoodTypeAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
