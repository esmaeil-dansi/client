import 'package:dog_datting_client/utils/constance.dart';
import 'package:hive/hive.dart';

part 'AdminRequestType.g.dart';

@HiveType(typeId: ADMIN_REQUEST_TYPE_DB_ID)
enum AdminRequestType {
  @HiveField(0)
  PLACE,
  @HiveField(1)
  SHOP,
  @HiveField(2)
  DOCTOR,
}
