import 'package:json_annotation/json_annotation.dart';

part 'user_search_res.g.dart';


@JsonSerializable()
class UserSearchRes {
  String uuid;
  String info;
  int lastUpdateTime;

  UserSearchRes(
      {required this.uuid, required this.info, required this.lastUpdateTime});

  factory UserSearchRes.fromJson(Map<String, dynamic> json) => _$UserSearchResFromJson(json);
}


