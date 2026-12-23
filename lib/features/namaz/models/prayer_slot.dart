import 'package:cubit_template/features/namaz/models/prayer_name.dart';

class PrayerSlot {
  const PrayerSlot({
    required this.name,
    required this.time,
    required this.mosqueTime,
  });

  final PrayerName name;
  final DateTime time;
  final DateTime mosqueTime;
}
