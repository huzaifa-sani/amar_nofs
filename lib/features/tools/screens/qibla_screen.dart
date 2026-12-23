import 'dart:math' as math;

import 'package:auto_route/annotations.dart';
import 'package:core_kit/core_kit_internal.dart';
import 'package:cubit_template/config/color/app_color.dart';
import 'package:cubit_template/core/utils/bangla_formatter.dart';
import 'package:cubit_template/core/utils/qibla_calculator.dart';
import 'package:cubit_template/core/widgets/app_card.dart';
import 'package:cubit_template/core/widgets/dotted_page_background.dart';
import 'package:material_ui/material_ui.dart';

@RoutePage()
class QiblaScreen extends StatelessWidget {
  const QiblaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final bearing = const QiblaCalculator().bearingFromNorth();
    return Scaffold(
      appBar: AppBar(
        title: const Text('কিবলা কম্পাস'),
        backgroundColor: colors.bACKGROUND_card,
        foregroundColor: colors.tEXT_dark,
      ),
      body: DottedPageBackground(
        child: Padding(
          padding: EdgeInsets.all(20.w),
          child: Column(
            children: [
              AppCard(
                child: Column(
                  children: [
                    CkText(
                      text: 'ঢাকা থেকে কাবার দিক',
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                      textColor: colors.tEXT_dark,
                    ),
                    8.height,
                    CkText(
                      text: '${BanglaFormatter.digits(bearing.round())}° উত্তর থেকে',
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                      textColor: colors.pRIMARY_brandClr,
                    ),
                    20.height,
                    Transform.rotate(
                      angle: bearing * math.pi / 180,
                      child: Icon(
                        Icons.navigation_rounded,
                        size: 120.w,
                        color: colors.pRIMARY_brandClr,
                      ),
                    ),
                    16.height,
                    CkText(
                      text: 'ফোন সমতল রেখে তীর বরাবর দাঁড়ালে কিবলামুখী হবেন।',
                      fontSize: 13,
                      textColor: colors.tEXT_sub,
                      isDescription: true,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
