import 'package:core_kit/core_kit_internal.dart';
import 'package:cubit_template/config/color/app_color.dart';
import 'package:cubit_template/core/utils/bangla_formatter.dart';
import 'package:cubit_template/features/tasbih/cubit/tasbih_cubit.dart';
import 'package:material_ui/material_ui.dart';

class TasbihTargetChips extends StatelessWidget {
  const TasbihTargetChips({
    required this.selected,
    required this.onSelected,
    super.key,
  });

  final int selected;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          ...TasbihCubit.targets.map((target) {
            final active = target == selected;
            return Padding(
              padding: EdgeInsets.only(right: 8.w),
              child: GestureDetector(
                onTap: () => onSelected(target),
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 8.h),
                  decoration: BoxDecoration(
                    color: active ? colors.pRIMARY_brandClr : colors.bACKGROUND_card,
                    borderRadius: BorderRadius.circular(18.r),
                    border: Border.all(color: colors.bACKGROUND_darkCardBoarder),
                  ),
                  child: CkText(
                    text: BanglaFormatter.digits(target),
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    textColor: active ? Colors.white : colors.tEXT_dark,
                  ),
                ),
              ),
            );
          }),
          GestureDetector(
            onTap: () => onSelected(50),
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 8.h),
              decoration: BoxDecoration(
                color: selected == 50 ? colors.pRIMARY_brandClr : colors.bACKGROUND_card,
                borderRadius: BorderRadius.circular(18.r),
                border: Border.all(color: colors.bACKGROUND_darkCardBoarder),
              ),
              child: CkText(
                text: 'কাস্টম',
                fontSize: 13,
                fontWeight: FontWeight.w700,
                textColor: selected == 50 ? Colors.white : colors.tEXT_dark,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
