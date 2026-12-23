import 'package:core_kit/core_kit_internal.dart';
import 'package:cubit_template/config/color/app_color.dart';
import 'package:cubit_template/core/widgets/app_card.dart';
import 'package:cubit_template/features/namaz/models/prayer_name.dart';
import 'package:cubit_template/features/report/cubit/report_state.dart';
import 'package:material_ui/material_ui.dart';

class WeeklyReportGrid extends StatelessWidget {
  const WeeklyReportGrid({required this.rows, super.key});

  final List<ReportDayRow> rows;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: CkText(
                  text: 'কোন নামাজ পড়া হয়েছে / হয়নি',
                  fontSize: 15,
                  fontWeight: FontWeight.w800,
                  textColor: colors.tEXT_dark,
                  textAlign: TextAlign.left,
                ),
              ),
              _Legend(color: colors.pRIMARY_brandClr, label: 'পড়া'),
              8.width,
              _Legend(color: colors.sTATUS_error, label: 'কাজা'),
            ],
          ),
          12.height,
          Row(
            children: [
              SizedBox(width: 42.w),
              ...PrayerName.values.map(
                (prayer) => Expanded(
                  child: CkText(
                    text: prayer.bangla,
                    fontSize: 11,
                    textColor: colors.tEXT_sub,
                  ),
                ),
              ),
            ],
          ),
          8.height,
          ...rows.map((row) {
            return Padding(
              padding: EdgeInsets.only(bottom: 8.h),
              child: Row(
                children: [
                  SizedBox(
                    width: 42.w,
                    child: CkText(
                      text: row.label,
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      textColor: colors.tEXT_dark,
                      textAlign: TextAlign.left,
                    ),
                  ),
                  ...PrayerName.values.map((prayer) {
                    return Expanded(
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 3.w),
                        child: _MarkCell(mark: row.marks[prayer]!),
                      ),
                    );
                  }),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }
}

class _Legend extends StatelessWidget {
  const _Legend({required this.color, required this.label});

  final Color color;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 8.w,
          height: 8.w,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        4.width,
        CkText(text: label, fontSize: 11, textColor: context.colors.tEXT_sub),
      ],
    );
  }
}

class _MarkCell extends StatelessWidget {
  const _MarkCell({required this.mark});

  final PrayerMark mark;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    late final Color bg;
    late final Widget child;
    switch (mark) {
      case PrayerMark.done:
        bg = colors.pRIMARY_brandClr;
        child = Icon(Icons.check, color: Colors.white, size: 16.w);
      case PrayerMark.missed:
        bg = const Color(0xFFF8D7DA);
        child = Icon(Icons.close, color: colors.sTATUS_error, size: 16.w);
      case PrayerMark.pending:
        bg = colors.bACKGROUND_darkCard;
        child = Icon(Icons.schedule, color: colors.tEXT_sub, size: 14.w);
    }
    return Container(
      height: 34.h,
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Center(child: child),
    );
  }
}
