import 'package:core_kit/core_kit_internal.dart';
import 'package:cubit_template/config/color/app_color.dart';
import 'package:cubit_template/core/utils/bangla_formatter.dart';
import 'package:cubit_template/core/widgets/app_card.dart';
import 'package:cubit_template/features/namaz/models/prayer_name.dart';
import 'package:cubit_template/features/report/cubit/report_state.dart';
import 'package:material_ui/material_ui.dart';

class QazaPlanCard extends StatelessWidget {
  const QazaPlanCard({required this.state, super.key});

  final ReportState state;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: CkText(
                  text: 'কাজা নামাজ রিকভারি প্ল্যান',
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                  textColor: colors.tEXT_dark,
                  textAlign: TextAlign.left,
                ),
              ),
              Icon(Icons.event_note_outlined, color: colors.sTATUS_warning),
            ],
          ),
          6.height,
          CkText(
            text:
                'প্রতি ওয়াক্তের সাথে ১টি করে কাজা পড়লে ${BanglaFormatter.digits(state.pendingQaza)} দিনে শেষ হবে',
            fontSize: 12,
            textColor: colors.tEXT_sub,
            textAlign: TextAlign.left,
            isDescription: true,
          ),
          12.height,
          Row(
            children: PrayerName.values.map((prayer) {
              return Expanded(
                child: Container(
                  margin: EdgeInsets.only(right: prayer == PrayerName.isha ? 0 : 6.w),
                  padding: EdgeInsets.symmetric(vertical: 10.h),
                  decoration: BoxDecoration(
                    color: colors.bACKGROUND_darkCard,
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: Column(
                    children: [
                      CkText(
                        text: prayer.bangla,
                        fontSize: 11,
                        textColor: colors.tEXT_sub,
                      ),
                      4.height,
                      CkText(
                        text: BanglaFormatter.twoDigits(state.qazaCounts[prayer] ?? 0),
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                        textColor: colors.tEXT_dark,
                      ),
                    ],
                  ),
                ),
              );
            }).toList(),
          ),
          14.height,
          CkText(
            text: 'আজ আদায়: ২ / ৫ কাজা',
            fontSize: 12,
            textColor: colors.tEXT_sub,
            textAlign: TextAlign.left,
          ),
          10.height,
          CkButton(
            titleText: '৫টি কাজা যোগ করুন',
            buttonHeight: 44,
            buttonRadius: 12,
            titleSize: 13,
            buttonColor: colors.pRIMARY_brandClr,
            titleColor: Colors.white,
            onTap: () {
              CkSnackBar(
                'আজকের কাজা তালিকায় যোগ হয়েছে',
                type: CkSnackBarType.success,
              );
            },
          ),
        ],
      ),
    );
  }
}
