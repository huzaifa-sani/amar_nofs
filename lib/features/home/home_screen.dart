import 'package:auto_route/annotations.dart';
import 'package:core_kit/core_kit_internal.dart';
import 'package:cubit_template/config/color/app_color.dart';
import 'package:cubit_template/features/auth/widgets/app_screen_layout.dart';
import 'package:cubit_template/features/home/widgets/deen_mate_app_bar.dart';
import 'package:cubit_template/features/home/widgets/prayer_banner_card.dart';
import 'package:material_ui/material_ui.dart';

@RoutePage()
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  bool _asrCompleted = false;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return AppScreenLayout(
      appBar: AmarNafsAppBar(
        onThemeToggle: () {
        },
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            PrayerBannerCard(
              hijriDate: '১৪ জুমাদাল আখিরা, ১৪৪৮ হি.',
              nextPrayerName: 'আসর',
              prayerTime: '০৪:০৫ PM',
              remainingTime: '০১:২৪:১৮',
              completedCount: _asrCompleted ? 3 : 2,
              totalCount: 5,
              onComplete: () {
                setState(() {
                  _asrCompleted = !_asrCompleted;
                });
              },
            ),
            20.height,
          ],
        ),
      ),
    );
  }
}
