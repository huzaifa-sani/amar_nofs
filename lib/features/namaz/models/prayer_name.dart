enum PrayerName { fajr, dhuhr, asr, maghrib, isha }

extension PrayerNameX on PrayerName {
  String get bangla {
    switch (this) {
      case PrayerName.fajr:
        return 'ফজর';
      case PrayerName.dhuhr:
        return 'যোহর';
      case PrayerName.asr:
        return 'আসর';
      case PrayerName.maghrib:
        return 'মাগরিব';
      case PrayerName.isha:
        return 'এশা';
    }
  }

  int get farzRakat {
    switch (this) {
      case PrayerName.fajr:
        return 2;
      case PrayerName.dhuhr:
        return 4;
      case PrayerName.asr:
        return 4;
      case PrayerName.maghrib:
        return 3;
      case PrayerName.isha:
        return 4;
    }
  }
}
