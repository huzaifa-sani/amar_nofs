import 'package:core_kit/core_kit_internal.dart';
import 'package:cubit_template/config/color/app_color.dart';
import 'package:cubit_template/core/utils/bangla_formatter.dart';
import 'package:cubit_template/core/widgets/app_card.dart';
import 'package:cubit_template/features/namaz/cubit/namaz_state.dart';
import 'package:cubit_template/features/namaz/models/prayer_name.dart';
import 'package:material_ui/material_ui.dart';

class NamazTrackerCard extends StatelessWidget {
  const NamazTrackerCard({
    required this.state,
    required this.onSelect,
    required this.onFarz,
    required this.onSunnat,
    required this.onNafl,
    super.key,
  });

  final NamazState state;
  final ValueChanged<PrayerName> onSelect;
  final VoidCallback onFarz;
  final VoidCallback onSunnat;
  final VoidCallback onNafl;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final selected = state.selectedPrayer;
    final slot = state.slotOf(selected);
    final log = state.logOf(selected);
    final isNext = selected == state.nextPrayer;

    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: EdgeInsets.all(8.w),
                decoration: BoxDecoration(
                  color: colors.pRIMARY_brandClr.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: Icon(
                  Icons.access_time_filled_rounded,
                  size: 20.w,
                  color: colors.pRIMARY_brandClr,
                ),
              ),
              10.width,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CkText(
                      text: 'নামাজ ট্র্যাকার',
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                      textColor: colors.tEXT_dark,
                      textAlign: TextAlign.left,
                    ),
                    CkText(
                      text: 'প্রতিটি ওয়াক্তের ফরজ, সুন্নত ও নফল ট্র্যাক করুন',
                      fontSize: 11,
                      textColor: colors.tEXT_sub,
                      textAlign: TextAlign.left,
                    ),
                  ],
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
                decoration: BoxDecoration(
                  color: colors.bACKGROUND_darkCard,
                  borderRadius: BorderRadius.circular(16.r),
                  border: Border.all(color: colors.border_divider),
                ),
                child: Row(
                  children: [
                    Icon(Icons.mosque_outlined, size: 13.w, color: colors.sTATUS_warning),
                    4.width,
                    CkText(
                      text: 'মসজিদ সময়',
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      textColor: colors.tEXT_sub,
                    ),
                  ],
                ),
              ),
            ],
          ),
          16.height,
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: PrayerName.values.map((prayer) {
                final done = state.logOf(prayer).farzDone;
                final active = prayer == selected;
                return Padding(
                  padding: EdgeInsets.only(right: 8.w),
                  child: GestureDetector(
                    onTap: () => onSelect(prayer),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      padding: EdgeInsets.symmetric(
                        horizontal: 16.w,
                        vertical: 10.h,
                      ),
                      decoration: BoxDecoration(
                        color: active
                            ? colors.tEXT_dark
                            : (done
                                ? colors.pRIMARY_brandClr.withValues(alpha: 0.12)
                                : colors.bACKGROUND_darkCard),
                        borderRadius: BorderRadius.circular(16.r),
                        border: Border.all(
                          color: active
                              ? colors.tEXT_dark
                              : (done
                                  ? colors.pRIMARY_brandClr.withValues(alpha: 0.3)
                                  : Colors.transparent),
                        ),
                      ),
                      child: Row(
                        children: [
                          if (done) ...[
                            Icon(
                              Icons.check_circle_rounded,
                              size: 14.w,
                              color: active ? Colors.white : colors.pRIMARY_brandClr,
                            ),
                            6.width,
                          ],
                          CkText(
                            text: prayer.bangla,
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            textColor: active
                                ? Colors.white
                                : (done ? colors.pRIMARY_brandClr : colors.tEXT_sub),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
          16.height,
          Divider(color: colors.border_divider, height: 1),
          16.height,
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        CkText(
                          text: selected.bangla,
                          fontSize: 22,
                          fontWeight: FontWeight.w800,
                          textColor: colors.tEXT_dark,
                          textAlign: TextAlign.left,
                        ),
                        if (isNext) ...[
                          8.width,
                          Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 8.w,
                              vertical: 3.h,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0xFFFFF1E4),
                              borderRadius: BorderRadius.circular(10.r),
                            ),
                            child: CkText(
                              text: 'পরবর্তী ওয়াক্ত',
                              fontSize: 10,
                              fontWeight: FontWeight.w700,
                              textColor: colors.sTATUS_warning,
                            ),
                          ),
                        ],
                      ],
                    ),
                    6.height,
                    Row(
                      children: [
                        Icon(Icons.schedule, size: 13.w, color: colors.tEXT_sub),
                        4.width,
                        CkText(
                          text: BanglaFormatter.time12(slot.time),
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          textColor: colors.tEXT_dark,
                        ),
                        4.width,
                        CkText(
                          text: '· হানাফি · জামাত +১০ মি.',
                          fontSize: 12,
                          textColor: colors.tEXT_sub,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          16.height,
          Row(
            children: [
              _TrackButton(
                label: log.farzDone
                    ? 'ফরজ সম্পন্ন ✓'
                    : 'ফরজ (${BanglaFormatter.digits(selected.farzRakat)} রাকাত)',
                filled: log.farzDone,
                icon: log.farzDone ? Icons.check : Icons.circle_outlined,
                onTap: onFarz,
              ),
              8.width,
              _TrackButton(
                label: log.sunnatDone ? 'সুন্নত সম্পন্ন ✓' : '+ সুন্নত',
                filled: log.sunnatDone,
                icon: log.sunnatDone ? Icons.check : Icons.add,
                onTap: onSunnat,
              ),
              8.width,
              _TrackButton(
                label: log.naflDone ? 'নফল সম্পন্ন ✓' : '+ নফল',
                filled: log.naflDone,
                icon: log.naflDone ? Icons.check : Icons.add,
                onTap: onNafl,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _TrackButton extends StatelessWidget {
  const _TrackButton({
    required this.label,
    required this.filled,
    required this.icon,
    required this.onTap,
  });

  final String label;
  final bool filled;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          height: 46.h,
          padding: EdgeInsets.symmetric(horizontal: 4.w),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: filled ? colors.pRIMARY_brandClr : colors.bACKGROUND_darkCard,
            borderRadius: BorderRadius.circular(14.r),
            border: Border.all(
              color: filled ? colors.pRIMARY_brandClr : colors.border_divider,
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 13.w,
                color: filled ? Colors.white : colors.tEXT_dark,
              ),
              4.width,
              Flexible(
                child: CkText(
                  text: label,
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  textColor: filled ? Colors.white : colors.tEXT_dark,
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
