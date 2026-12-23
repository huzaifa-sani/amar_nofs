import 'package:auto_route/annotations.dart';
import 'package:core_kit/core_kit_internal.dart';
import 'package:cubit_template/config/color/app_color.dart';
import 'package:cubit_template/core/utils/bangla_formatter.dart';
import 'package:cubit_template/core/widgets/app_card.dart';
import 'package:cubit_template/core/widgets/dotted_page_background.dart';
import 'package:material_ui/material_ui.dart';

@RoutePage()
class QuranScreen extends StatelessWidget {
  const QuranScreen({super.key});

  static const _surahs = [
    ('الفاتحة', 'আল-ফাতিহা', '৭ আয়াত'),
    ('البقرة', 'আল-বাকারা', '২৮৬ আয়াত'),
    ('يس', 'ইয়াসিন', '৮৩ আয়াত'),
    ('الرحمن', 'আর-রাহমান', '৭৮ আয়াত'),
    ('الملك', 'আল-মুলক', '৩০ আয়াত'),
    ('الإخلاص', 'আল-ইখলাস', '৪ আয়াত'),
    ('الفلق', 'আল-ফালাক', '৫ আয়াত'),
    ('الناس', 'আন-নাস', '৬ আয়াত'),
  ];

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Scaffold(
      appBar: AppBar(
        title: const Text('অফলাইন কুরআন'),
        backgroundColor: colors.bACKGROUND_card,
        foregroundColor: colors.tEXT_dark,
      ),
      body: DottedPageBackground(
        child: ListView.separated(
          padding: EdgeInsets.all(16.w),
          itemCount: _surahs.length,
          separatorBuilder: (_, _) => 10.height,
          itemBuilder: (context, index) {
            final surah = _surahs[index];
            return AppCard(
              child: Row(
                children: [
                  Container(
                    width: 36.w,
                    height: 36.w,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: colors.pRIMARY_priLight,
                      borderRadius: BorderRadius.circular(10.r),
                    ),
                    child: CkText(
                      text: BanglaFormatter.digits(index + 1),
                      fontSize: 13,
                      fontWeight: FontWeight.w800,
                      textColor: colors.pRIMARY_brandClr,
                    ),
                  ),
                  12.width,
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CkText(
                          text: surah.$2,
                          fontSize: 15,
                          fontWeight: FontWeight.w800,
                          textColor: colors.tEXT_dark,
                          textAlign: TextAlign.left,
                        ),
                        CkText(
                          text: surah.$3,
                          fontSize: 12,
                          textColor: colors.tEXT_sub,
                          textAlign: TextAlign.left,
                        ),
                      ],
                    ),
                  ),
                  CkText(
                    text: surah.$1,
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    textColor: colors.pRIMARY_brandClr,
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
