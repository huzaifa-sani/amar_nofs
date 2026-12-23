import 'package:cubit_template/features/namaz/models/prayer_name.dart';
import 'package:equatable/equatable.dart';

enum ReportRange { weekly, monthly }

enum PrayerMark { done, missed, pending }

class ReportDayRow {
  const ReportDayRow({required this.label, required this.marks});

  final String label;
  final Map<PrayerName, PrayerMark> marks;
}

class ReportState extends Equatable {
  const ReportState({
    required this.range,
    required this.weekRows,
    required this.monthPercent,
    required this.streakDays,
    required this.bestStreak,
    required this.totalWaqt,
    required this.dailyAverage,
    required this.qazaCounts,
  });

  final ReportRange range;
  final List<ReportDayRow> weekRows;
  final int monthPercent;
  final int streakDays;
  final int bestStreak;
  final int totalWaqt;
  final int dailyAverage;
  final Map<PrayerName, int> qazaCounts;

  int get pendingQaza => qazaCounts.values.fold(0, (sum, value) => sum + value);

  ReportState copyWith({ReportRange? range}) {
    return ReportState(
      range: range ?? this.range,
      weekRows: weekRows,
      monthPercent: monthPercent,
      streakDays: streakDays,
      bestStreak: bestStreak,
      totalWaqt: totalWaqt,
      dailyAverage: dailyAverage,
      qazaCounts: qazaCounts,
    );
  }

  @override
  List<Object?> get props => [range, weekRows, monthPercent, streakDays];
}
