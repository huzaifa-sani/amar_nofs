import 'package:core_kit/core_kit_internal.dart';
import 'package:cubit_template/config/color/app_color.dart';
import 'package:cubit_template/core/utils/bangla_formatter.dart';
import 'package:cubit_template/core/widgets/app_card.dart';
import 'package:material_ui/material_ui.dart';

class DailyTaskCard extends StatelessWidget {
  const DailyTaskCard({required this.completedCount, super.key});

  final int completedCount;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final remaining = 5 - completedCount;
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: CkText(
                  text: 'আজকের ফরজ',
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  textColor: colors.tEXT_dark,
                  textAlign: TextAlign.left,
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 2.h),
                decoration: BoxDecoration(
                  color: colors.sTATUS_warning.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(8.r),
                ),
                child: CkText(
                  text: '${BanglaFormatter.digits(completedCount)} / ৫',
                  fontSize: 14,
                  fontWeight: FontWeight.w800,
                  textColor: colors.sTATUS_warning,
                ),
              ),
            ],
          ),
          12.height,
          Row(
            children: List.generate(5, (index) {
              final done = index < completedCount;
              return Expanded(
                child: Container(
                  height: 8.h,
                  margin: EdgeInsets.only(right: index == 4 ? 0 : 6.w),
                  decoration: BoxDecoration(
                    color: done ? colors.pRIMARY_brandClr : colors.bACKGROUND_darkCard,
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                ),
              );
            }),
          ),
          12.height,
          CkText(
            text: remaining == 0
                ? 'আলহামদুলিল্লাহ, সব ফরজ সম্পন্ন!'
                : 'বাকি আছে: ${BanglaFormatter.digits(remaining)} ওয়াক্ত',
            fontSize: 11,
            textColor: remaining == 0 ? colors.pRIMARY_brandClr : colors.tEXT_sub,
            fontWeight: FontWeight.w600,
            textAlign: TextAlign.left,
          ),
        ],
      ),
    );
  }
}
