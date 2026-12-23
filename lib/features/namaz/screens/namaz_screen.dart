import 'package:core_kit/core_kit_internal.dart';
import 'package:cubit_template/core/widgets/section_header.dart';
import 'package:cubit_template/features/namaz/cubit/namaz_cubit.dart';
import 'package:cubit_template/features/namaz/cubit/namaz_state.dart';
import 'package:cubit_template/features/namaz/widgets/daily_task_card.dart';
import 'package:cubit_template/features/namaz/widgets/home_tasbih_card.dart';
import 'package:cubit_template/features/namaz/widgets/namaz_tracker_card.dart';
import 'package:cubit_template/features/namaz/widgets/prayer_banner_card.dart';
import 'package:cubit_template/features/namaz/widgets/smart_tip_card.dart';
import 'package:cubit_template/features/namaz/widgets/today_schedule_card.dart';
import 'package:cubit_template/features/shell/cubit/shell_cubit.dart';
import 'package:cubit_template/features/shell/cubit/shell_state.dart';
import 'package:cubit_template/features/tasbih/cubit/tasbih_cubit.dart';
import 'package:cubit_template/features/tasbih/cubit/tasbih_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

class NamazScreen extends StatelessWidget {
  const NamazScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NamazCubit, NamazState>(
      builder: (context, namaz) {
        return BlocBuilder<TasbihCubit, TasbihState>(
          builder: (context, tasbih) {
            final namazCubit = context.read<NamazCubit>();
            final nextSlot = namaz.slotOf(namaz.nextPrayer);
            return ListView(
              padding: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 28.h),
              children: [
                PrayerBannerCard(
                  hijriDate: namaz.hijriDate.formatted,
                  nextPrayer: namaz.nextPrayer,
                  prayerTime: nextSlot.time,
                  remaining: namaz.remaining,
                  completedCount: namaz.completedFarz,
                ),
                16.height,
                const SectionHeader(title: 'আজকের ৫ ওয়াক্ত নামাজ'),
                10.height,
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: DailyTaskCard(completedCount: namaz.completedFarz),
                    ),
                    12.width,
                    Expanded(
                      child: HomeTasbihCard(
                        state: tasbih,
                        onIncrement: context.read<TasbihCubit>().increment,
                      ),
                    ),
                  ],
                ),
                16.height,
                NamazTrackerCard(
                  state: namaz,
                  onSelect: namazCubit.selectPrayer,
                  onFarz: () => namazCubit.toggleFarz(namaz.selectedPrayer),
                  onSunnat: () => namazCubit.toggleSunnat(namaz.selectedPrayer),
                  onNafl: () => namazCubit.toggleNafl(namaz.selectedPrayer),
                ),
                16.height,
                TodayScheduleCard(
                  state: namaz,
                  onSeeReport: () =>
                      context.read<ShellCubit>().selectTab(AppTab.report),
                ),
                16.height,
                const SmartTipCard(),
              ],
            );
          },
        );
      },
    );
  }
}
