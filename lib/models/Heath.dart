import 'package:json_annotation/json_annotation.dart';

part 'Heath.g.dart';

@JsonSerializable()
class Heath {
  HeathType type;
  Map<String, dynamic> body;

  Heath({required this.type, required this.body});

  factory Heath.fromJson(Map<String, dynamic> json) => _$HeathFromJson(json);

  Map<String, dynamic> toJson() => _$HeathToJson(this);
}

enum HeathType {
  FOOD,
  VET_VISIT,
  Diary,
  Deworming,
  DiseasePattern,
  Medication,
  TickProtection,
  Vaccinations,
  Weight,
}

class HeathRes{
  Heath heath;
  List<String> fileUuids;
  int id;

  HeathRes(this.heath, this.fileUuids,this.id);
}
