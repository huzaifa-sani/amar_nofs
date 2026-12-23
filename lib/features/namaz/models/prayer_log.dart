class PrayerLog {
  const PrayerLog({
    this.farzDone = false,
    this.sunnatDone = false,
    this.naflDone = false,
  });

  final bool farzDone;
  final bool sunnatDone;
  final bool naflDone;

  PrayerLog copyWith({
    bool? farzDone,
    bool? sunnatDone,
    bool? naflDone,
  }) {
    return PrayerLog(
      farzDone: farzDone ?? this.farzDone,
      sunnatDone: sunnatDone ?? this.sunnatDone,
      naflDone: naflDone ?? this.naflDone,
    );
  }
}
