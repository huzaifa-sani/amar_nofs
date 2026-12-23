import 'package:core_kit/core_kit_internal.dart';
import 'package:cubit_template/config/color/app_color.dart';
import 'package:cubit_template/core/utils/bangla_formatter.dart';
import 'package:cubit_template/core/widgets/app_card.dart';
import 'package:cubit_template/features/namaz/cubit/namaz_state.dart';
import 'package:cubit_template/features/namaz/models/prayer_name.dart';
import 'package:material_ui/material_ui.dart';

class TodayScheduleCard extends StatelessWidget {
  const TodayScheduleCard({
    required this.state,
    required this.onSeeReport,
    super.key,
  });

  final NamazState state;
  final VoidCallback onSeeReport;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: EdgeInsets.all(8.w),
                decoration: BoxDecoration(
                  color: colors.sTATUS_warning.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: Icon(
                  Icons.calendar_today_rounded,
                  size: 18.w,
                  color: colors.sTATUS_warning,
                ),
              ),
              10.width,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CkText(
                      text: 'আজকের সময়সূচি',
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                      textColor: colors.tEXT_dark,
                      textAlign: TextAlign.left,
                    ),
                    CkText(
                      text: 'ওয়াক্ত অনুযায়ী আজান ও জামাতের সময়',
                      fontSize: 11,
                      textColor: colors.tEXT_sub,
                      textAlign: TextAlign.left,
                    ),
                  ],
                ),
              ),
              GestureDetector(
                onTap: onSeeReport,
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
                  decoration: BoxDecoration(
                    color: colors.sTATUS_warning.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: CkText(
                    text: 'রিপোর্ট দেখুন →',
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    textColor: colors.sTATUS_warning,
                  ),
                ),
              ),
            ],
          ),
          14.height,
          ...state.slots.map((slot) {
            final done = state.logOf(slot.name).farzDone;
            final current = slot.name == state.nextPrayer;
            return Container(
              padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 8.w),
              margin: EdgeInsets.symmetric(vertical: 2.h),
              decoration: BoxDecoration(
                color: current
                    ? colors.sTATUS_warning.withValues(alpha: 0.08)
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(12.r),
                border: current
                    ? Border.all(color: colors.sTATUS_warning.withValues(alpha: 0.3))
                    : null,
              ),
              child: Row(
                children: [
                  Container(
                    width: 8.w,
                    height: 8.w,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: done
                          ? colors.pRIMARY_brandClr
                          : (current ? colors.sTATUS_warning : colors.border_divider),
                    ),
                  ),
                  10.width,
                  Expanded(
                    child: Row(
                      children: [
                        CkText(
                          text: slot.name.bangla,
                          fontSize: 15,
                          fontWeight: current ? FontWeight.w800 : FontWeight.w600,
                          textColor: current ? colors.sTATUS_warning : colors.tEXT_dark,
                          textAlign: TextAlign.left,
                        ),
                        if (current) ...[
                          6.width,
                          Container(
                            padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 2.h),
                            decoration: BoxDecoration(
                              color: colors.sTATUS_warning,
                              borderRadius: BorderRadius.circular(6.r),
                            ),
                            child: const CkText(
                              text: 'চলমান',
                              fontSize: 9,
                              fontWeight: FontWeight.w700,
                              textColor: Colors.white,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      CkText(
                        text: BanglaFormatter.time12(slot.time),
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        textColor: current ? colors.sTATUS_warning : colors.tEXT_dark,
                      ),
                      if (done)
                        CkText(
                          text: 'পড়া হয়েছে ✓',
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          textColor: colors.pRIMARY_brandClr,
                        ),
                    ],
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }
}
