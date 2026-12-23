import 'package:core_kit/core_kit_internal.dart';
import 'package:cubit_template/config/color/app_color.dart';
import 'package:cubit_template/core/utils/bangla_formatter.dart';
import 'package:cubit_template/core/widgets/app_card.dart';
import 'package:cubit_template/features/seerah/cubit/seerah_state.dart';
import 'package:material_ui/material_ui.dart';

class SeerahQuizCard extends StatelessWidget {
  const SeerahQuizCard({
    required this.state,
    required this.onAnswer,
    super.key,
  });

  final SeerahState state;
  final ValueChanged<int> onAnswer;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final quiz = state.chapter.quiz;
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: CkText(
                  text: 'ছোট কুইজ: জ্ঞান যাচাই',
                  fontSize: 15,
                  fontWeight: FontWeight.w800,
                  textColor: colors.tEXT_dark,
                  textAlign: TextAlign.left,
                ),
              ),
              CkText(
                text:
                    'প্রশ্ন ${BanglaFormatter.digits(state.currentIndex + 1)} / ${BanglaFormatter.digits(15)}',
                fontSize: 12,
                fontWeight: FontWeight.w700,
                textColor: colors.pRIMARY_brandClr,
              ),
            ],
          ),
          10.height,
          CkText(
            text: quiz.question,
            fontSize: 14,
            textColor: colors.tEXT_dark,
            textAlign: TextAlign.left,
            isDescription: true,
          ),
          12.height,
          ...List.generate(quiz.options.length, (index) {
            final selected = state.selectedOption == index;
            Color border = colors.bACKGROUND_darkCardBoarder;
            Color bg = colors.bACKGROUND_darkCard;
            if (state.answered && index == quiz.correctIndex) {
              border = colors.pRIMARY_brandClr;
              bg = colors.pRIMARY_priLight;
            } else if (state.answered && selected) {
              border = colors.sTATUS_error;
              bg = const Color(0xFFFDECEC);
            }
            return Padding(
              padding: EdgeInsets.only(bottom: 8.h),
              child: GestureDetector(
                onTap: () => onAnswer(index),
                child: Container(
                  width: double.infinity,
                  padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                  decoration: BoxDecoration(
                    color: bg,
                    borderRadius: BorderRadius.circular(12.r),
                    border: Border.all(color: border),
                  ),
                  child: CkText(
                    text: quiz.options[index],
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    textColor: colors.tEXT_dark,
                    textAlign: TextAlign.left,
                  ),
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}
