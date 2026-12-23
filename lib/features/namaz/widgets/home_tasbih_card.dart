import 'package:core_kit/core_kit_internal.dart';
import 'package:cubit_template/config/color/app_color.dart';
import 'package:cubit_template/core/utils/bangla_formatter.dart';
import 'package:cubit_template/core/widgets/app_card.dart';
import 'package:cubit_template/features/tasbih/cubit/tasbih_state.dart';
import 'package:material_ui/material_ui.dart';

class HomeTasbihCard extends StatelessWidget {
  const HomeTasbihCard({
    required this.state,
    required this.onIncrement,
    super.key,
  });

  final TasbihState state;
  final VoidCallback onIncrement;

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
                  text: 'সুবহানাল্লাহ',
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  textColor: colors.tEXT_dark,
                  textAlign: TextAlign.left,
                ),
              ),
              CkText(
                text:
                    '${BanglaFormatter.digits(state.count)} / ${BanglaFormatter.digits(state.target)}',
                fontSize: 14,
                fontWeight: FontWeight.w800,
                textColor: colors.sTATUS_warning,
              ),
            ],
          ),
          10.height,
          CkText(
            text: state.phrase.arabic,
            fontSize: 20,
            fontWeight: FontWeight.w700,
            textColor: colors.tEXT_dark,
            textAlign: TextAlign.left,
          ),
          8.height,
          Align(
            alignment: Alignment.centerRight,
            child: GestureDetector(
              onTap: onIncrement,
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 6.h),
                decoration: BoxDecoration(
                  color: colors.pRIMARY_brandClr.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.add, size: 14.w, color: colors.pRIMARY_brandClr),
                    4.width,
                    CkText(
                      text: '১ গণনা',
                      fontSize: 12,
                      fontWeight: FontWeight.w800,
                      textColor: colors.pRIMARY_brandClr,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
