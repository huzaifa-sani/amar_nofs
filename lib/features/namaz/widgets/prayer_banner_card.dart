import 'package:core_kit/core_kit_internal.dart';
import 'package:cubit_template/core/utils/bangla_formatter.dart';
import 'package:cubit_template/features/namaz/models/prayer_name.dart';
import 'package:material_ui/material_ui.dart';

class PrayerBannerCard extends StatelessWidget {
  const PrayerBannerCard({
    required this.hijriDate,
    required this.nextPrayer,
    required this.prayerTime,
    required this.remaining,
    required this.completedCount,
    super.key,
  });

  final String hijriDate;
  final PrayerName nextPrayer;
  final DateTime prayerTime;
  final Duration remaining;
  final int completedCount;

  @override
  Widget build(BuildContext context) {
    final progress = completedCount / 5;
    return Container(
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF1E3F30), Color(0xFF10243F)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.15),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Row(
                  children: [
                    Icon(
                      Icons.calendar_month_outlined,
                      size: 14.w,
                      color: const Color(0xFFE2C56A),
                    ),
                    6.width,
                    CkText(
                      text: hijriDate,
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      textColor: const Color(0xFFE2C56A),
                    ),
                  ],
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.h),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(20.r),
                  border: Border.all(
                    color: Colors.white.withValues(alpha: 0.15),
                  ),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.lock_outline_rounded,
                      size: 12.w,
                      color: const Color(0xFFE2C56A),
                    ),
                    4.width,
                    const CkText(
                      text: 'লোকেশন ডিভাইসে সুরক্ষিত',
                      fontSize: 10,
                      fontWeight: FontWeight.w500,
                      textColor: Colors.white,
                    ),
                  ],
                ),
              ),
            ],
          ),
          16.height,
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 3.h),
                      decoration: BoxDecoration(
                        color: const Color(0xFFE2C56A).withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(8.r),
                      ),
                      child: CkText(
                        text: 'পরবর্তী ওয়াক্ত: ${nextPrayer.bangla}',
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        textColor: const Color(0xFFE2C56A),
                      ),
                    ),
                    6.height,
                    CkText(
                      text: BanglaFormatter.time12(prayerTime),
                      fontSize: 36,
                      fontWeight: FontWeight.w900,
                      textColor: Colors.white,
                      textAlign: TextAlign.left,
                    ),
                  ],
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 10.h),
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.25),
                  borderRadius: BorderRadius.circular(16.r),
                  border: Border.all(
                    color: const Color(0xFFE2C56A).withValues(alpha: 0.3),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    const CkText(
                      text: 'বাকি আছে',
                      fontSize: 11,
                      fontWeight: FontWeight.w500,
                      textColor: Color(0xFFE2C56A),
                    ),
                    4.height,
                    CkText(
                      text: BanglaFormatter.countdown(remaining),
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                      textColor: Colors.white,
                    ),
                  ],
                ),
              ),
            ],
          ),
          20.height,
          Row(
            children: [
              const Expanded(
                child: CkText(
                  text: 'আজকের ফরজ অগ্রগতি',
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  textColor: Color(0xFFE2C56A),
                  textAlign: TextAlign.left,
                ),
              ),
              CkText(
                text: '${BanglaFormatter.digits(completedCount)} / ৫ ওয়াক্ত সম্পন্ন',
                fontSize: 12,
                fontWeight: FontWeight.w600,
                textColor: Colors.white70,
              ),
            ],
          ),
          8.height,
          ClipRRect(
            borderRadius: BorderRadius.circular(8.r),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 10.h,
              backgroundColor: Colors.white.withValues(alpha: 0.15),
              valueColor: const AlwaysStoppedAnimation(Color(0xFFE2C56A)),
            ),
          ),
        ],
      ),
    );
  }
}
