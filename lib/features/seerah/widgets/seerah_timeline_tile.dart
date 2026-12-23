import 'package:core_kit/core_kit_internal.dart';
import 'package:cubit_template/config/color/app_color.dart';
import 'package:cubit_template/features/seerah/models/seerah_chapter.dart';
import 'package:material_ui/material_ui.dart';

class SeerahTimelineTile extends StatelessWidget {
  const SeerahTimelineTile({
    required this.chapter,
    required this.completed,
    required this.current,
    required this.onTap,
    super.key,
  });

  final SeerahChapter chapter;
  final bool completed;
  final bool current;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.only(bottom: 10.h),
        padding: EdgeInsets.all(14.w),
        decoration: BoxDecoration(
          color: colors.bACKGROUND_card,
          borderRadius: BorderRadius.circular(14.r),
          border: Border.all(
            color: current ? colors.pRIMARY_brandClr : colors.bACKGROUND_darkCardBoarder,
          ),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CkText(
                    text: chapter.orderLabel,
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                    textColor: colors.tEXT_dark,
                    textAlign: TextAlign.left,
                  ),
                  4.height,
                  CkText(
                    text: chapter.title,
                    fontSize: 12,
                    textColor: colors.tEXT_sub,
                    textAlign: TextAlign.left,
                  ),
                ],
              ),
            ),
            Icon(
              completed
                  ? Icons.check_circle
                  : current
                  ? Icons.play_circle_outline
                  : Icons.chevron_right,
              color: completed
                  ? colors.pRIMARY_brandClr
                  : current
                  ? colors.sTATUS_warning
                  : colors.tEXT_sub,
            ),
          ],
        ),
      ),
    );
  }
}
