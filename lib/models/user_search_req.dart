import 'package:dog_datting_client/db/Location.dart';
import 'package:json_annotation/json_annotation.dart';

part 'user_search_req.g.dart';

@JsonSerializable()
class UserSearchReq {
  String have;
  String looking;
  String? gender;
  Location location;
  int radius;

  UserSearchReq(
      {required this.have,
      required this.looking,
      this.gender,
      required this.radius,
      required this.location});

  Map<String, dynamic> toJson() => _$UserSearchReqToJson(this);
}
