class UpdateLookReq {
  bool mate;
  bool walk;
  bool playingPartner;

  UpdateLookReq(
      {required this.mate, required this.walk, required this.playingPartner});

  Map<String, dynamic> toJson() =>
      {"mate": mate, "walk": walk, "playingPartner": playingPartner};
}
