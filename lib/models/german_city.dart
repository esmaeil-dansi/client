import 'package:latlong2/latlong.dart';

class GermanCity {
  LatLng latLng;
  String name;
  String state;

  GermanCity({
    required this.latLng,
    required this.name,
    required this.state,
  });

  factory GermanCity.fromJson(Map<String, dynamic> json) => GermanCity(
        latLng: LatLng(double.parse(json["coords"]["lat"]),
            double.parse(json["coords"]["lon"])),
        name: json["name"],
        state: json["state"],
      );
}
