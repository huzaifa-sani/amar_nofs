import 'package:core_kit/core_kit_internal.dart';
import 'package:cubit_template/config/color/app_color.dart';
import 'package:cubit_template/core/widgets/app_card.dart';
import 'package:cubit_template/core/widgets/section_header.dart';
import 'package:cubit_template/features/seerah/cubit/seerah_cubit.dart';
import 'package:cubit_template/features/seerah/cubit/seerah_state.dart';
import 'package:cubit_template/features/seerah/data/seerah_catalog.dart';
import 'package:cubit_template/features/seerah/widgets/seerah_quiz_card.dart';
import 'package:cubit_template/features/seerah/widgets/seerah_timeline_tile.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

class SeerahScreen extends StatelessWidget {
  const SeerahScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return BlocBuilder<SeerahCubit, SeerahState>(
      builder: (context, state) {
        final cubit = context.read<SeerahCubit>();
        final chapter = state.chapter;
        return ListView(
          padding: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 24.h),
          children: [
            const SectionHeader(
              title: 'নবীদের ইতিহাস',
              actionLabel: 'অনলাইন পাঠ',
            ),
            14.height,
            AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: CkText(
                          text: 'সর্বশেষ অধ্যায় · নবী মুহাম্মাদ ﷺ',
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          textColor: colors.sTATUS_warning,
                          textAlign: TextAlign.left,
                        ),
                      ),
                      CkText(
                        text: 'نُورٌ عَلَىٰ نُورٍ',
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        textColor: colors.pRIMARY_brandClr,
                      ),
                    ],
                  ),
                  10.height,
                  CkText(
                    text: chapter.title,
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                    textColor: colors.tEXT_dark,
                    textAlign: TextAlign.left,
                  ),
                  8.height,
                  CkText(
                    text: chapter.summary,
                    fontSize: 13,
                    textColor: colors.tEXT_sub,
                    textAlign: TextAlign.left,
                    isDescription: true,
                  ),
                ],
              ),
            ),
            16.height,
            CkText(
              text: 'ইতিহাস টাইমলাইন (জন্ম থেকে ওফাত)',
              fontSize: 15,
              fontWeight: FontWeight.w800,
              textColor: colors.tEXT_dark,
              textAlign: TextAlign.left,
            ),
            10.height,
            ...List.generate(SeerahCatalog.chapters.length, (index) {
              final item = SeerahCatalog.chapters[index];
              return SeerahTimelineTile(
                chapter: item,
                completed: state.completedIds.contains(item.id),
                current: index == state.currentIndex,
                onTap: () => cubit.openChapter(index),
              );
            }),
            8.height,
            SeerahQuizCard(state: state, onAnswer: cubit.answer),
            if (state.answered && state.isCorrect) ...[
              12.height,
              CkButton(
                titleText: 'পরের অধ্যায়',
                buttonColor: colors.pRIMARY_brandClr,
                titleColor: Colors.white,
                onTap: cubit.nextChapter,
              ),
            ],
          ],
        );
      },
    );
  }
}
