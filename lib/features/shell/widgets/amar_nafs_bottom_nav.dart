import 'package:core_kit/core_kit_internal.dart';
import 'package:cubit_template/config/color/app_color.dart';
import 'package:cubit_template/features/shell/cubit/shell_state.dart';
import 'package:material_ui/material_ui.dart';

class AmarNafsBottomNav extends StatelessWidget {
  const AmarNafsBottomNav({
    required this.current,
    required this.onChanged,
    super.key,
  });

  final AppTab current;
  final ValueChanged<AppTab> onChanged;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return SafeArea(
      top: false,
      child: Padding(
        padding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 12.h),
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 8.h),
          decoration: BoxDecoration(
            color: colors.bACKGROUND_card,
            borderRadius: BorderRadius.circular(28.r),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.08),
                blurRadius: 20,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Row(
            children: [
              _NavItem(
                tab: AppTab.namaz,
                current: current,
                icon: Icons.access_time_rounded,
                label: 'নামাজ',
                onChanged: onChanged,
              ),
              _NavItem(
                tab: AppTab.report,
                current: current,
                icon: Icons.bar_chart_rounded,
                label: 'রিপোর্ট',
                onChanged: onChanged,
              ),
              _NavItem(
                tab: AppTab.tasbih,
                current: current,
                icon: Icons.fingerprint_rounded,
                label: 'তাসবিহ',
                onChanged: onChanged,
              ),
              _NavItem(
                tab: AppTab.seerah,
                current: current,
                icon: Icons.menu_book_rounded,
                label: 'নবীগণ',
                onChanged: onChanged,
              ),
              _NavItem(
                tab: AppTab.tools,
                current: current,
                icon: Icons.grid_view_rounded,
                label: 'টুলস',
                onChanged: onChanged,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.tab,
    required this.current,
    required this.icon,
    required this.label,
    required this.onChanged,
  });

  final AppTab tab;
  final AppTab current;
  final IconData icon;
  final String label;
  final ValueChanged<AppTab> onChanged;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final selected = tab == current;
    return Expanded(
      child: GestureDetector(
        onTap: () => onChanged(tab),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: EdgeInsets.symmetric(vertical: 8.h),
          decoration: BoxDecoration(
            color: selected ? const Color(0xFFE8EEFF) : Colors.transparent,
            borderRadius: BorderRadius.circular(22.r),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                icon,
                size: 22.w,
                color: selected ? colors.pRIMARY_brandClr : colors.tEXT_sub,
              ),
              4.height,
              CkText(
                text: label,
                fontSize: 11,
                fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                textColor: selected ? colors.pRIMARY_brandClr : colors.tEXT_sub,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
