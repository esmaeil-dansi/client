import 'package:hive/hive.dart';

part 'PlaceType.g.dart';
@HiveType(typeId: 100)
enum PlaceType {
  @HiveField(0)
  ALL,
  @HiveField(1)
  DOG,
  @HiveField(2)
  CAT,
  @HiveField(3)
  HORSE,
  @HiveField(4)
  RABBIT
}
