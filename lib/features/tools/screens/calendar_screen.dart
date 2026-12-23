import 'package:auto_route/annotations.dart';
import 'package:core_kit/core_kit_internal.dart';
import 'package:cubit_template/config/color/app_color.dart';
import 'package:cubit_template/core/utils/bangla_formatter.dart';
import 'package:cubit_template/core/utils/hijri_calendar.dart';
import 'package:cubit_template/core/widgets/app_card.dart';
import 'package:cubit_template/core/widgets/dotted_page_background.dart';
import 'package:material_ui/material_ui.dart';

@RoutePage()
class CalendarScreen extends StatelessWidget {
  const CalendarScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final now = DateTime.now();
    final hijri = HijriCalendar.fromGregorian(now);
    return Scaffold(
      appBar: AppBar(
        title: const Text('হিজরি ও রমজান'),
        backgroundColor: colors.bACKGROUND_card,
        foregroundColor: colors.tEXT_dark,
      ),
      body: DottedPageBackground(
        child: Padding(
          padding: EdgeInsets.all(16.w),
          child: Column(
            children: [
              AppCard(
                child: Column(
                  children: [
                    CkText(
                      text: hijri.formatted,
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                      textColor: colors.pRIMARY_brandClr,
                    ),
                    8.height,
                    CkText(
                      text:
                          '${BanglaFormatter.weekday(now)}, ${BanglaFormatter.digits(now.day)} ${BanglaFormatter.monthYear(now)}',
                      fontSize: 14,
                      textColor: colors.tEXT_sub,
                    ),
                    16.height,
                    CkText(
                      text: hijri.month == 9
                          ? 'এখন রমজান মাস। সেহরি ও ইফতারের সময় নামাজ ট্যাবে দেখুন।'
                          : 'রমজান এলে এখানে সেহরি-ইফতারের প্রস্তুতি দেখাবে।',
                      fontSize: 13,
                      textColor: colors.tEXT_dark,
                      isDescription: true,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
