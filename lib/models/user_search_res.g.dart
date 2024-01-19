// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_search_res.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserSearchRes _$UserSearchResFromJson(Map<String, dynamic> json) =>
    UserSearchRes(
      uuid: json['uuid'] as String,
      info: json['info'] as String,
      lastUpdateTime: json['lastUpdateTime'] as int,
    );

Map<String, dynamic> _$UserSearchResToJson(UserSearchRes instance) =>
    <String, dynamic>{
      'uuid': instance.uuid,
      'info': instance.info,
      'lastUpdateTime': instance.lastUpdateTime,
    };
