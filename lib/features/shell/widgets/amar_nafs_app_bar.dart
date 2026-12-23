import 'package:core_kit/core_kit_internal.dart';
import 'package:cubit_template/config/color/app_color.dart';
import 'package:cubit_template/core/constants/app_constants.dart';
import 'package:cubit_template/core/utils/bangla_formatter.dart';
import 'package:material_ui/material_ui.dart';

class AmarNafsAppBar extends StatelessWidget implements PreferredSizeWidget {
  const AmarNafsAppBar({
    required this.streakDays,
    required this.isDark,
    super.key,
    this.onThemeToggle,
  });

  final int streakDays;
  final bool isDark;
  final VoidCallback? onThemeToggle;

  @override
  Size get preferredSize => const Size.fromHeight(74);

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Material(
      color: colors.bACKGROUND_card,
      child: SafeArea(
        bottom: false,
        child: Container(
          height: 74,
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(color: colors.bACKGROUND_darkCardBoarder),
            ),
          ),
          child: Row(
            children: [
              Container(
                width: 42.w,
                height: 42.w,
                decoration: BoxDecoration(
                  color: colors.pRIMARY_brandClr,
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: Icon(
                  Icons.mosque_rounded,
                  color: Colors.white,
                  size: 22.w,
                ),
              ),
              10.width,
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CkText(
                      text: AppConstants.appName,
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                      textColor: colors.tEXT_dark,
                      textAlign: TextAlign.left,
                    ),
                    CkText(
                      text: AppConstants.locationLabel,
                      fontSize: 12,
                      textColor: colors.tEXT_sub,
                      textAlign: TextAlign.left,
                    ),
                  ],
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
                decoration: BoxDecoration(
                  color: colors.pRIMARY_priLight,
                  borderRadius: BorderRadius.circular(20.r),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.local_fire_department_rounded,
                      size: 16.w,
                      color: colors.pRIMARY_brandClr,
                    ),
                    4.width,
                    CkText(
                      text: '${BanglaFormatter.digits(streakDays)} দিন',
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      textColor: colors.pRIMARY_brandClr,
                    ),
                  ],
                ),
              ),
              8.width,
              GestureDetector(
                onTap: onThemeToggle,
                child: Container(
                  width: 40.w,
                  height: 40.w,
                  decoration: BoxDecoration(
                    color: colors.bACKGROUND_darkCard,
                    shape: BoxShape.circle,
                    border: Border.all(color: colors.bACKGROUND_darkCardBoarder),
                  ),
                  child: Icon(
                    isDark ? Icons.light_mode_outlined : Icons.dark_mode_outlined,
                    size: 20.w,
                    color: colors.tEXT_dark,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
