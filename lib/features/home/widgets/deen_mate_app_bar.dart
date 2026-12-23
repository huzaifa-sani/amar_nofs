import 'package:core_kit/core_kit_internal.dart';
import 'package:cubit_template/config/color/app_color.dart';
import 'package:material_ui/material_ui.dart';

class AmarNafsAppBar extends StatelessWidget implements PreferredSizeWidget {
  final VoidCallback? onThemeToggle;
  final VoidCallback? onNotificationClick;
  final VoidCallback? onLocationClick;

  const AmarNafsAppBar({
    super.key,
    this.onThemeToggle,
    this.onNotificationClick,
    this.onLocationClick,
  });

  @override
  Size get preferredSize => Size.fromHeight(75.h);

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
      decoration: BoxDecoration(
        color: colors.bACKGROUND_darkPage,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.15),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: SafeArea(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Left: Sleek Branding & Location Selector
            Row(
              children: [
                Container(
                  width: 44.w,
                  height: 44.w,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF3B5343), Color(0xFF243629)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(12.w),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF3B5343).withValues(alpha: 0.3),
                        blurRadius: 6,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Icon(
                    Icons.mosque_rounded,
                    color: colors.ratingPremiumTags_goldAccent,
                    size: 24.w,
                  ),
                ),
                12.width,
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Row(
                      children: [
                        CkText(
                          text: 'Amar Nafs',
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          textColor: colors.tEXT_white,
                        ),
                        4.width,
                        Container(
                          width: 6.w,
                          height: 6.w,
                          decoration: BoxDecoration(
                            color: colors.ratingPremiumTags_goldAccent,
                            shape: BoxShape.circle,
                          ),
                        ),
                      ],
                    ),
                    2.height,
                    GestureDetector(
                      onTap: onLocationClick,
                      child: Row(
                        children: [
                          Icon(
                            Icons.location_pin,
                            size: 12.w,
                            color: colors.ratingPremiumTags_goldAccent,
                          ),
                          4.width,
                          CkText(
                            text: 'ঢাকা · অফলাইন মোড',
                            fontSize: 11,
                            fontWeight: FontWeight.w500,
                            textColor: colors.tEXT_subDark,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),

            // Right: Streak Badge, Notifications & Theme Toggle
            Row(
              children: [
                // Streak Badge
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
                  decoration: BoxDecoration(
                    color: colors.bACKGROUND_darkCard,
                    borderRadius: BorderRadius.circular(20.w),
                    border: Border.all(color: colors.bACKGROUND_darkCardBoarder, width: 1),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.local_fire_department_rounded,
                        size: 16.w,
                        color: colors.ratingPremiumTags_goldAccent,
                      ),
                      4.width,
                      CkText(
                        text: '১২ দিন',
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        textColor: colors.tEXT_white,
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
                      borderRadius: BorderRadius.circular(12.w),
                      border: Border.all(color: colors.bACKGROUND_darkCardBoarder, width: 1),
                    ),
                    child: Icon(
                      Icons.dark_mode_outlined,
                      size: 20.w,
                      color: colors.ratingPremiumTags_goldAccent,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
