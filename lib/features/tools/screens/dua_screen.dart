import 'package:auto_route/annotations.dart';
import 'package:core_kit/core_kit_internal.dart';
import 'package:cubit_template/config/color/app_color.dart';
import 'package:cubit_template/core/widgets/app_card.dart';
import 'package:cubit_template/core/widgets/dotted_page_background.dart';
import 'package:material_ui/material_ui.dart';

@RoutePage()
class DuaScreen extends StatelessWidget {
  const DuaScreen({super.key});

  static const _duas = [
    ('সকালের জিকির', 'أَصْبَحْنَا وَأَصْبَحَ الْمُلْكُ لِلَّهِ', 'আমরা সকালে উপনীত হয়েছি এবং রাজত্ব আল্লাহর।'),
    ('নামাজের পর', 'أَسْتَغْفِرُ اللَّهَ', 'আমি আল্লাহর কাছে ক্ষমা চাই।'),
    ('ঘুমের আগে', 'بِاسْمِكَ اللَّهُمَّ أَمُوتُ وَأَحْيَا', 'হে আল্লাহ, আপনার নামেই মরি ও বাঁচি।'),
    ('মসজিদে প্রবেশ', 'اللَّهُمَّ افْتَحْ لِي أَبْوَابَ رَحْمَتِكَ', 'হে আল্লাহ, আমার জন্য রহমতের দরজা খুলে দিন।'),
  ];

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Scaffold(
      appBar: AppBar(
        title: const Text('দৈনিক দোয়া'),
        backgroundColor: colors.bACKGROUND_card,
        foregroundColor: colors.tEXT_dark,
      ),
      body: DottedPageBackground(
        child: ListView.separated(
          padding: EdgeInsets.all(16.w),
          itemCount: _duas.length,
          separatorBuilder: (_, _) => 10.height,
          itemBuilder: (context, index) {
            final dua = _duas[index];
            return AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CkText(
                    text: dua.$1,
                    fontSize: 15,
                    fontWeight: FontWeight.w800,
                    textColor: colors.tEXT_dark,
                    textAlign: TextAlign.left,
                  ),
                  8.height,
                  CkText(
                    text: dua.$2,
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    textColor: colors.pRIMARY_brandClr,
                    textAlign: TextAlign.right,
                  ),
                  8.height,
                  CkText(
                    text: dua.$3,
                    fontSize: 13,
                    textColor: colors.tEXT_sub,
                    textAlign: TextAlign.left,
                    isDescription: true,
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
