import 'package:core_kit/core_kit_internal.dart';
import 'package:cubit_template/config/color/app_color.dart';
import 'package:material_ui/material_ui.dart';

class SmartTipCard extends StatelessWidget {
  const SmartTipCard({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: colors.bACKGROUND_darkCard,
        borderRadius: BorderRadius.circular(18.r),
        border: Border.all(color: colors.border_divider),
      ),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(8.w),
            decoration: BoxDecoration(
              color: colors.sTATUS_warning.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: Icon(Icons.auto_awesome, color: colors.sTATUS_warning, size: 20.w),
          ),
          12.width,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const CkText(
                  text: 'ইসলামিক স্মার্ট টিপস',
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  textColor: Colors.amber,
                  textAlign: TextAlign.left,
                ),
                4.height,
                CkText(
                  text: 'আসরের পর সূরা ফালাক ও নাস পড়া অত্যন্ত ফজিলতপূর্ণ। সময়মতো জামাতে নামাজ আদায় করুন।',
                  fontSize: 12,
                  textColor: colors.tEXT_sub,
                  textAlign: TextAlign.left,
                  isDescription: true,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
