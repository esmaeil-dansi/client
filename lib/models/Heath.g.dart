// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'Heath.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Heath _$HeathFromJson(Map<String, dynamic> json) => Heath(
      type: $enumDecode(_$HeathTypeEnumMap, json['type']),
      body: json['body'] as Map<String, dynamic>,
    );

Map<String, dynamic> _$HeathToJson(Heath instance) => <String, dynamic>{
      'type': _$HeathTypeEnumMap[instance.type]!,
      'body': instance.body,
    };

const _$HeathTypeEnumMap = {
  HeathType.FOOD: 'FOOD',
  HeathType.VET_VISIT: 'VET_VISIT',
  HeathType.Diary: 'Diary',
  HeathType.Deworming: 'Deworming',
  HeathType.DiseasePattern: 'DiseasePattern',
  HeathType.Medication: 'Medication',
  HeathType.TickProtection: 'TickProtection',
  HeathType.Vaccinations: 'Vaccinations',
  HeathType.Weight: 'Weight',
};
