import 'package:cubit_template/config/bloc/safe_cubit.dart';
import 'package:cubit_template/features/namaz/models/prayer_name.dart';
import 'package:cubit_template/features/report/cubit/report_state.dart';

class ReportCubit extends SafeCubit<ReportState> {
  ReportCubit() : super(_seed());

  void setRange(ReportRange range) => emit(state.copyWith(range: range));

  static ReportState _seed() {
    Map<PrayerName, PrayerMark> row(List<PrayerMark> marks) {
      return {
        for (var i = 0; i < PrayerName.values.length; i++)
          PrayerName.values[i]: marks[i],
      };
    }

    return ReportState(
      range: ReportRange.weekly,
      monthPercent: 88,
      streakDays: 12,
      bestStreak: 29,
      totalWaqt: 142,
      dailyAverage: 5,
      qazaCounts: const {
        PrayerName.fajr: 4,
        PrayerName.dhuhr: 28,
        PrayerName.asr: 36,
        PrayerName.maghrib: 26,
        PrayerName.isha: 28,
      },
      weekRows: [
        ReportDayRow(
          label: 'আজ',
          marks: row(const [
            PrayerMark.done,
            PrayerMark.done,
            PrayerMark.pending,
            PrayerMark.pending,
            PrayerMark.pending,
          ]),
        ),
        ReportDayRow(
          label: 'মঙ্গল',
          marks: row(const [
            PrayerMark.done,
            PrayerMark.done,
            PrayerMark.done,
            PrayerMark.done,
            PrayerMark.done,
          ]),
        ),
        ReportDayRow(
          label: 'সোম',
          marks: row(const [
            PrayerMark.missed,
            PrayerMark.done,
            PrayerMark.done,
            PrayerMark.done,
            PrayerMark.done,
          ]),
        ),
        ReportDayRow(
          label: 'রবি',
          marks: row(const [
            PrayerMark.done,
            PrayerMark.done,
            PrayerMark.missed,
            PrayerMark.done,
            PrayerMark.done,
          ]),
        ),
      ],
    );
  }
}
