import 'package:cubit_template/core/utils/hijri_calendar.dart';
import 'package:cubit_template/features/namaz/models/prayer_log.dart';
import 'package:cubit_template/features/namaz/models/prayer_name.dart';
import 'package:cubit_template/features/namaz/models/prayer_slot.dart';
import 'package:equatable/equatable.dart';

class NamazState extends Equatable {
  const NamazState({
    required this.now,
    required this.hijriDate,
    required this.slots,
    required this.logs,
    required this.selectedPrayer,
    required this.nextPrayer,
    required this.remaining,
  });

  final DateTime now;
  final HijriDate hijriDate;
  final List<PrayerSlot> slots;
  final Map<PrayerName, PrayerLog> logs;
  final PrayerName selectedPrayer;
  final PrayerName nextPrayer;
  final Duration remaining;

  int get completedFarz =>
      logs.values.where((log) => log.farzDone).length;

  PrayerSlot slotOf(PrayerName name) =>
      slots.firstWhere((slot) => slot.name == name);

  PrayerLog logOf(PrayerName name) => logs[name] ?? const PrayerLog();

  NamazState copyWith({
    DateTime? now,
    HijriDate? hijriDate,
    List<PrayerSlot>? slots,
    Map<PrayerName, PrayerLog>? logs,
    PrayerName? selectedPrayer,
    PrayerName? nextPrayer,
    Duration? remaining,
  }) {
    return NamazState(
      now: now ?? this.now,
      hijriDate: hijriDate ?? this.hijriDate,
      slots: slots ?? this.slots,
      logs: logs ?? this.logs,
      selectedPrayer: selectedPrayer ?? this.selectedPrayer,
      nextPrayer: nextPrayer ?? this.nextPrayer,
      remaining: remaining ?? this.remaining,
    );
  }

  @override
  List<Object?> get props => [
    now,
    hijriDate.day,
    hijriDate.month,
    hijriDate.year,
    slots,
    logs,
    selectedPrayer,
    nextPrayer,
    remaining,
  ];
}
