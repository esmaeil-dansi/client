import 'package:dog_datting_client/utils/constance.dart';
import 'package:hive/hive.dart';

part 'PerType.g.dart';

@HiveType(typeId: MedicationPerType_db_id)
enum PerType {
  @HiveField(0)
  Day,
  @HiveField(1)
  MONTH,
  @HiveField(2)
  WEEK,
  @HiveField(3)
  YEAR,

}
