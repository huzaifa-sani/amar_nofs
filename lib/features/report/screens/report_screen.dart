import 'package:core_kit/core_kit_internal.dart';
import 'package:cubit_template/config/color/app_color.dart';
import 'package:cubit_template/core/utils/bangla_formatter.dart';
import 'package:cubit_template/core/widgets/section_header.dart';
import 'package:cubit_template/features/report/cubit/report_cubit.dart';
import 'package:cubit_template/features/report/cubit/report_state.dart';
import 'package:cubit_template/features/report/widgets/qaza_plan_card.dart';
import 'package:cubit_template/features/report/widgets/report_stat_card.dart';
import 'package:cubit_template/features/report/widgets/weekly_report_grid.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

class ReportScreen extends StatelessWidget {
  const ReportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return BlocBuilder<ReportCubit, ReportState>(
      builder: (context, state) {
        return ListView(
          padding: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 24.h),
          children: [
            SectionHeader(
              title: 'নামাজ রিপোর্ট ও কাজা',
              actionLabel: BanglaFormatter.monthYear(DateTime.now()),
            ),
            14.height,
            Row(
              children: [
                ReportStatCard(
                  label: 'এই সপ্তাহে',
                  value: '${BanglaFormatter.digits(state.monthPercent)}%',
                  caption: '৩১ / ৩৫ ওয়াক্ত',
                  valueColor: colors.pRIMARY_brandClr,
                ),
                8.width,
                ReportStatCard(
                  label: 'টানা স্ট্রিক',
                  value: '${BanglaFormatter.digits(state.streakDays)} দিন',
                  caption: 'সর্বোচ্চ: ${BanglaFormatter.digits(state.bestStreak)} দিন',
                  valueColor: colors.sTATUS_warning,
                ),
                8.width,
                ReportStatCard(
                  label: 'বাকি কাজা',
                  value: BanglaFormatter.digits(state.pendingQaza),
                  caption: 'দৈনিক ${BanglaFormatter.digits(state.dailyAverage)} ওয়াক্ত',
                  valueColor: colors.sTATUS_error,
                ),
              ],
            ),
            14.height,
            Container(
              padding: EdgeInsets.all(4.w),
              decoration: BoxDecoration(
                color: colors.bACKGROUND_darkCard,
                borderRadius: BorderRadius.circular(14.r),
              ),
              child: Row(
                children: [
                  _RangeChip(
                    label: 'সাপ্তাহিক রিপোর্ট',
                    selected: state.range == ReportRange.weekly,
                    onTap: () =>
                        context.read<ReportCubit>().setRange(ReportRange.weekly),
                  ),
                  _RangeChip(
                    label: 'মাসিক সামারি',
                    selected: state.range == ReportRange.monthly,
                    onTap: () =>
                        context.read<ReportCubit>().setRange(ReportRange.monthly),
                  ),
                ],
              ),
            ),
            14.height,
            WeeklyReportGrid(rows: state.weekRows),
            14.height,
            QazaPlanCard(state: state),
          ],
        );
      },
    );
  }
}

class _RangeChip extends StatelessWidget {
  const _RangeChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          height: 40.h,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: selected ? colors.bACKGROUND_card : Colors.transparent,
            borderRadius: BorderRadius.circular(12.r),
          ),
          child: CkText(
            text: label,
            fontSize: 13,
            fontWeight: FontWeight.w700,
            textColor: selected ? colors.pRIMARY_brandClr : colors.tEXT_sub,
          ),
        ),
      ),
    );
  }
}
