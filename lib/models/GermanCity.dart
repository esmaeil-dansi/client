class GermanCity {
  Coords coords;
  String name;
  String state;

  GermanCity({
    required this.coords,
    required this.name,
    required this.state,
  });

  factory GermanCity.fromJson(Map<String, dynamic> json) => GermanCity(
        coords: Coords.fromJson(json["coords"]),
        name: json["name"],
        state: json["state"],
      );
}

class Coords {
  double lat;
  double lon;

  Coords(this.lat, this.lon);

  factory Coords.fromJson(Map<String, dynamic> json) =>
      Coords(double.parse(json["lat"]), double.parse(json["lon"]));
}
