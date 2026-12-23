import 'package:core_kit/core_kit_internal.dart';
import 'package:cubit_template/config/color/app_color.dart';
import 'package:cubit_template/core/widgets/app_card.dart';
import 'package:material_ui/material_ui.dart';

class ToolGridCard extends StatelessWidget {
  const ToolGridCard({
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.subtitle,
    required this.onTap,
    super.key,
  });

  final IconData icon;
  final Color iconColor;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return AppCard(
      onTap: onTap,
      padding: EdgeInsets.all(14.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: iconColor, size: 22.w),
          10.height,
          CkText(
            text: title,
            fontSize: 14,
            fontWeight: FontWeight.w800,
            textColor: colors.tEXT_dark,
            textAlign: TextAlign.left,
          ),
          4.height,
          CkText(
            text: subtitle,
            fontSize: 11,
            textColor: colors.tEXT_sub,
            textAlign: TextAlign.left,
          ),
        ],
      ),
    );
  }
}
