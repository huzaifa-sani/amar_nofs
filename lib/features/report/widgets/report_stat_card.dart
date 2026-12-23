import 'package:core_kit/core_kit_internal.dart';
import 'package:cubit_template/config/color/app_color.dart';
import 'package:cubit_template/core/widgets/app_card.dart';
import 'package:material_ui/material_ui.dart';

class ReportStatCard extends StatelessWidget {
  const ReportStatCard({
    required this.label,
    required this.value,
    required this.caption,
    required this.valueColor,
    super.key,
  });

  final String label;
  final String value;
  final String caption;
  final Color valueColor;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Expanded(
      child: AppCard(
        padding: EdgeInsets.all(12.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CkText(
              text: label,
              fontSize: 12,
              textColor: colors.tEXT_sub,
              textAlign: TextAlign.left,
            ),
            8.height,
            CkText(
              text: value,
              fontSize: 22,
              fontWeight: FontWeight.w800,
              textColor: valueColor,
              textAlign: TextAlign.left,
            ),
            4.height,
            CkText(
              text: caption,
              fontSize: 11,
              textColor: colors.tEXT_sub,
              textAlign: TextAlign.left,
            ),
          ],
        ),
      ),
    );
  }
}
