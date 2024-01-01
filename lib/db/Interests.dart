import 'package:dog_datting_client/utils/constance.dart';
import 'package:hive/hive.dart';

part 'Interests.g.dart';

@HiveType(typeId: INTERESTES_TYPE_DB_ID)
class Interests {
  @HiveField(1)
  String name;

  @HiveField(2)
  int id;

  Interests({
    required this.name,
    this.id = 0,
  });
}
