import 'package:core_kit/core_kit_internal.dart';
import 'package:cubit_template/config/color/app_color.dart';
import 'package:cubit_template/core/utils/bangla_formatter.dart';
import 'package:cubit_template/core/widgets/app_card.dart';
import 'package:cubit_template/core/widgets/section_header.dart';
import 'package:cubit_template/features/tasbih/cubit/tasbih_cubit.dart';
import 'package:cubit_template/features/tasbih/cubit/tasbih_state.dart';
import 'package:cubit_template/features/tasbih/widgets/tasbih_target_chips.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

class TasbihScreen extends StatelessWidget {
  const TasbihScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return BlocBuilder<TasbihCubit, TasbihState>(
      builder: (context, state) {
        final cubit = context.read<TasbihCubit>();
        return ListView(
          padding: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 24.h),
          children: [
            SectionHeader(
              title: 'তাসবিহ ও জিকির',
              actionLabel: 'ফোকাস মোড',
              onAction: cubit.toggleFocusMode,
            ),
            12.height,
            TasbihTargetChips(
              selected: state.target,
              onSelected: cubit.setTarget,
            ),
            14.height,
            AppCard(
              child: Column(
                children: [
                  CkText(
                    text: state.phrase.arabic,
                    fontSize: 28,
                    fontWeight: FontWeight.w700,
                    textColor: colors.pRIMARY_brandClr,
                  ),
                  6.height,
                  CkText(
                    text: state.phrase.bangla,
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    textColor: colors.tEXT_dark,
                  ),
                  4.height,
                  CkText(
                    text: 'ট্যাপ করলে গোনা হবে · ${state.phrase.meaning}',
                    fontSize: 12,
                    textColor: colors.tEXT_sub,
                  ),
                ],
              ),
            ),
            14.height,
            GestureDetector(
              onTap: cubit.increment,
              child: Container(
                height: state.focusMode ? 360.h : 280.h,
                decoration: BoxDecoration(
                  color: colors.pRIMARY_brandClr,
                  borderRadius: BorderRadius.circular(24.r),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CkText(
                      text: BanglaFormatter.digits(state.count),
                      fontSize: 64,
                      fontWeight: FontWeight.w800,
                      textColor: Colors.white,
                    ),
                    8.height,
                    CkText(
                      text: 'লক্ষ্য: ${BanglaFormatter.digits(state.target)}',
                      fontSize: 14,
                      textColor: Colors.white70,
                    ),
                    16.height,
                    const CkText(
                      text: 'গুনতে যেকোনো জায়গায় ট্যাপ করুন',
                      fontSize: 13,
                      textColor: Colors.white70,
                    ),
                  ],
                ),
              ),
            ),
            14.height,
            AppCard(
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CkText(
                          text: 'আজকের মোট জিকির',
                          fontSize: 12,
                          textColor: colors.tEXT_sub,
                          textAlign: TextAlign.left,
                        ),
                        4.height,
                        CkText(
                          text: '${BanglaFormatter.digits(state.todayTotal)} বার',
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                          textColor: colors.tEXT_dark,
                          textAlign: TextAlign.left,
                        ),
                      ],
                    ),
                  ),
                  GestureDetector(
                    onTap: cubit.nextPhrase,
                    child: Container(
                      width: 42.w,
                      height: 42.w,
                      decoration: BoxDecoration(
                        color: colors.bACKGROUND_darkCard,
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                      child: Icon(Icons.sync, color: colors.pRIMARY_brandClr),
                    ),
                  ),
                  8.width,
                  GestureDetector(
                    onTap: cubit.reset,
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 14.w,
                        vertical: 10.h,
                      ),
                      decoration: BoxDecoration(
                        color: colors.bACKGROUND_darkCard,
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                      child: CkText(
                        text: 'রিসেট',
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        textColor: colors.tEXT_dark,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}
