import 'package:core_kit/core_kit_internal.dart';
import 'package:cubit_template/config/color/app_color.dart';
import 'package:material_ui/material_ui.dart';

class PrayerBannerCard extends StatelessWidget {

  final String hijriDate;
  final String nextPrayerName;
  final String prayerTime;
  final String remainingTime;
  final int completedCount;
  final int totalCount;
  final VoidCallback? onComplete;

  const PrayerBannerCard({
    super.key,
    required this.hijriDate,
    required this.nextPrayerName,
    required this.prayerTime,
    required this.remainingTime,
    required this.completedCount,
    required this.totalCount,
    this.onComplete,
  });

  @override
  Widget build(BuildContext context) {

    final colors = context.colors;
    double progressRatio = completedCount / totalCount;

    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: const Color(0xFF31493C),
        borderRadius: BorderRadius.circular(16.w),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CkText(
                text: hijriDate,
                fontSize: 13,
                fontWeight: FontWeight.w500,
                textColor: colors.ratingPremiumTags_goldAccent,
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(20.w),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.verified_user_outlined,
                      size: 12.w,
                      color: colors.ratingPremiumTags_goldAccent,
                    ),
                    4.width,
                    CkText(
                      text: 'লোকেশন শুধু ডিভাইসে',
                      fontSize: 11,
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
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CkText(
                    text: 'পরবর্তী ওয়াক্ত: $nextPrayerName',
                    fontSize: 13,
                    textColor: Colors.white70,
                  ),
                  4.height,
                  CkText(
                    text: prayerTime,
                    fontSize: 34,
                    fontWeight: FontWeight.w700,
                    textColor: Colors.white,
                  ),
                ],
              ),

              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [

                  CkText(
                    text: 'বাকি আছে',
                    fontSize: 12,
                    textColor: Colors.white70,
                  ),

                  4.height,

                  CkText(
                    text: remainingTime,
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    textColor: colors.ratingPremiumTags_goldAccent,
                  ),

                ],
              ),
            ],
          ),

          20.height,

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CkText(
                text: 'আজকের ফরজ অগ্রগতি',
                fontSize: 12,
                fontWeight: FontWeight.w600,
                textColor: colors.ratingPremiumTags_goldAccent,
              ),
              CkText(
                text: '$completedCount / $totalCount ওয়াক্ত সম্পন্ন',
                fontSize: 12,
                fontWeight: FontWeight.w500,
                textColor: Colors.white70,
              ),
            ],
          ),
          8.height,
          ClipRRect(
            borderRadius: BorderRadius.circular(4.w),
            child: LinearProgressIndicator(
              value: progressRatio,
              minHeight: 8.h,
              backgroundColor: Colors.black.withValues(alpha: 0.2),
              valueColor: AlwaysStoppedAnimation<Color>(colors.ratingPremiumTags_goldAccent),
            ),
          ),
        ],
      ),
    );
  }
}
