String dateMapper(int birthDate) {
  var d = DateTime.now()
      .difference(DateTime.fromMillisecondsSinceEpoch(birthDate))
      .inDays;
  if (d >= 365) {
    var y = d / 365;
    var m = y.floor();

    return "${y.round()}\t year $m\t month";
  } else {
    var m = (d / 30).floor();
    var day = d - (m * 30);
    return "${m.floor()}\t month $day\t day";
  }
}
