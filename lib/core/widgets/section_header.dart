import 'package:core_kit/core_kit_internal.dart';
import 'package:cubit_template/config/color/app_color.dart';
import 'package:material_ui/material_ui.dart';

class SectionHeader extends StatelessWidget {
  const SectionHeader({
    required this.title,
    super.key,
    this.actionLabel,
    this.onAction,
  });

  final String title;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Row(
      children: [
        Expanded(
          child: CkText(
            text: title,
            fontSize: 22,
            fontWeight: FontWeight.w800,
            textColor: colors.tEXT_dark,
            textAlign: TextAlign.left,
          ),
        ),
        if (actionLabel != null)
          GestureDetector(
            onTap: onAction,
            child: CkText(
              text: actionLabel!,
              fontSize: 13,
              fontWeight: FontWeight.w700,
              textColor: colors.sTATUS_warning,
              textAlign: TextAlign.right,
            ),
          ),
      ],
    );
  }
}
