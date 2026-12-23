import 'dart:async';

import 'package:cubit_template/config/bloc/safe_cubit.dart';
import 'package:cubit_template/core/constants/app_constants.dart';
import 'package:cubit_template/core/utils/hijri_calendar.dart';
import 'package:cubit_template/core/utils/prayer_time_calculator.dart';
import 'package:cubit_template/features/namaz/cubit/namaz_state.dart';
import 'package:cubit_template/features/namaz/models/prayer_log.dart';
import 'package:cubit_template/features/namaz/models/prayer_name.dart';
import 'package:cubit_template/features/namaz/models/prayer_slot.dart';

class NamazCubit extends SafeCubit<NamazState> {
  NamazCubit({PrayerTimeCalculator? calculator})
    : _calculator = calculator ?? const PrayerTimeCalculator(),
      super(_initialState(calculator ?? const PrayerTimeCalculator())) {
    _timer = Timer.periodic(const Duration(seconds: 1), (_) => tick());
  }

  final PrayerTimeCalculator _calculator;
  Timer? _timer;

  static NamazState _initialState(PrayerTimeCalculator calculator) {
    final now = DateTime.now();
    return _buildState(
      calculator: calculator,
      now: now,
      logs: {
        PrayerName.fajr: const PrayerLog(farzDone: true, sunnatDone: true),
        PrayerName.dhuhr: const PrayerLog(farzDone: true, sunnatDone: true),
        PrayerName.asr: const PrayerLog(),
        PrayerName.maghrib: const PrayerLog(),
        PrayerName.isha: const PrayerLog(),
      },
      selected: _nextPrayer(calculator, DateTime.now()),
    );
  }

  void tick() {
    emit(
      _buildState(
        calculator: _calculator,
        now: DateTime.now(),
        logs: state.logs,
        selected: state.selectedPrayer,
      ),
    );
  }

  void selectPrayer(PrayerName prayer) {
    emit(state.copyWith(selectedPrayer: prayer));
  }

  void toggleFarz(PrayerName prayer) {
    _updateLog(prayer, (log) => log.copyWith(farzDone: !log.farzDone));
  }

  void toggleSunnat(PrayerName prayer) {
    _updateLog(prayer, (log) => log.copyWith(sunnatDone: !log.sunnatDone));
  }

  void toggleNafl(PrayerName prayer) {
    _updateLog(prayer, (log) => log.copyWith(naflDone: !log.naflDone));
  }

  void _updateLog(PrayerName prayer, PrayerLog Function(PrayerLog log) update) {
    final logs = Map<PrayerName, PrayerLog>.from(state.logs);
    logs[prayer] = update(state.logOf(prayer));
    emit(state.copyWith(logs: logs));
  }

  static NamazState _buildState({
    required PrayerTimeCalculator calculator,
    required DateTime now,
    required Map<PrayerName, PrayerLog> logs,
    required PrayerName selected,
  }) {
    final today = calculator.calculate(now);
    final tomorrow = calculator.calculate(now.add(const Duration(days: 1)));
    final slots = [
      _slot(PrayerName.fajr, today.fajr),
      _slot(PrayerName.dhuhr, today.dhuhr),
      _slot(PrayerName.asr, today.asr),
      _slot(PrayerName.maghrib, today.maghrib),
      _slot(PrayerName.isha, today.isha),
    ];

    final next = _nextPrayer(calculator, now);
    DateTime nextTime = tomorrow.fajr;
    for (final slot in slots) {
      if (slot.name == next && slot.time.isAfter(now)) {
        nextTime = slot.time;
        break;
      }
    }

    return NamazState(
      now: now,
      hijriDate: HijriCalendar.fromGregorian(now),
      slots: slots,
      logs: logs,
      selectedPrayer: selected,
      nextPrayer: next,
      remaining: nextTime.difference(now),
    );
  }

  static PrayerName _nextPrayer(PrayerTimeCalculator calculator, DateTime now) {
    final today = calculator.calculate(now);
    final times = [
      (PrayerName.fajr, today.fajr),
      (PrayerName.dhuhr, today.dhuhr),
      (PrayerName.asr, today.asr),
      (PrayerName.maghrib, today.maghrib),
      (PrayerName.isha, today.isha),
    ];
    for (final item in times) {
      if (item.$2.isAfter(now)) return item.$1;
    }
    return PrayerName.fajr;
  }

  static PrayerSlot _slot(PrayerName name, DateTime time) {
    return PrayerSlot(
      name: name,
      time: time,
      mosqueTime: time.add(
        const Duration(minutes: AppConstants.mosqueOffsetMinutes),
      ),
    );
  }

  @override
  Future<void> close() {
    _timer?.cancel();
    return super.close();
  }
}
