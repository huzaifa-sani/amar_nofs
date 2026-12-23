import 'package:auto_route/annotations.dart';
import 'package:core_kit/core_kit_internal.dart';
import 'package:cubit_template/config/color/app_color.dart';
import 'package:cubit_template/core/utils/bangla_formatter.dart';
import 'package:cubit_template/core/widgets/app_card.dart';
import 'package:cubit_template/core/widgets/dotted_page_background.dart';
import 'package:material_ui/material_ui.dart';

@RoutePage()
class AsmaScreen extends StatelessWidget {
  const AsmaScreen({super.key});

  static const _names = [
    ('الرَّحْمَنُ', 'আর-রাহমান', 'পরম দয়ালু'),
    ('الرَّحِيمُ', 'আর-রাহিম', 'অসীম দয়ালু'),
    ('الْمَلِكُ', 'আল-মালিক', 'সর্বভৌম অধিপতি'),
    ('الْقُدُّوسُ', 'আল-কুদ্দুস', 'মহাপবিত্র'),
    ('السَّلَامُ', 'আস-সালাম', 'শান্তিদাতা'),
    ('الْمُؤْمِنُ', 'আল-মুমিন', 'নিরাপত্তাদাতা'),
    ('الْعَزِيزُ', 'আল-আজিজ', 'মহাপরাক্রমশালী'),
    ('الْغَفَّارُ', 'আল-গাফফার', 'পরম ক্ষমাশীল'),
  ];

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Scaffold(
      appBar: AppBar(
        title: const Text('আল্লাহর সুন্দর নাম'),
        backgroundColor: colors.bACKGROUND_card,
        foregroundColor: colors.tEXT_dark,
      ),
      body: DottedPageBackground(
        child: ListView.separated(
          padding: EdgeInsets.all(16.w),
          itemCount: _names.length,
          separatorBuilder: (_, _) => 10.height,
          itemBuilder: (context, index) {
            final item = _names[index];
            return AppCard(
              child: Row(
                children: [
                  CkText(
                    text: BanglaFormatter.digits(index + 1),
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    textColor: colors.pRIMARY_brandClr,
                  ),
                  12.width,
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CkText(
                          text: item.$2,
                          fontSize: 15,
                          fontWeight: FontWeight.w800,
                          textColor: colors.tEXT_dark,
                          textAlign: TextAlign.left,
                        ),
                        CkText(
                          text: item.$3,
                          fontSize: 12,
                          textColor: colors.tEXT_sub,
                          textAlign: TextAlign.left,
                        ),
                      ],
                    ),
                  ),
                  CkText(
                    text: item.$1,
                    fontSize: 20,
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
