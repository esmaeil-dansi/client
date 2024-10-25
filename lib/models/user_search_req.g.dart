// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_search_req.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserSearchReq _$UserSearchReqFromJson(Map<String, dynamic> json) =>
    UserSearchReq(
      have: json['have'] as String,
      looking: json['looking'] as String,
      radius: json['radius'] as int,
      gender: json['gender'] as String?,
      location: Location.fromJson(json['location'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$UserSearchReqToJson(UserSearchReq instance) =>
    <String, dynamic>{
      'have': instance.have,
      'looking': instance.looking,
      'gender': instance.gender,
      'location': instance.location,
      'radius': instance.radius,
    };
