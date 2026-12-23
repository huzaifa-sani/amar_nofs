import 'package:auto_route/annotations.dart';
import 'package:core_kit/core_kit_internal.dart';
import 'package:cubit_template/config/bloc/cubit_scope.dart';
import 'package:cubit_template/config/color/app_color.dart';
import 'package:cubit_template/core/constants/app_constants.dart';
import 'package:cubit_template/core/widgets/dotted_page_background.dart';
import 'package:cubit_template/features/splash/cubit/splash_cubit.dart';
import 'package:material_ui/material_ui.dart';

@RoutePage()
class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Scaffold(
      body: DottedPageBackground(
        child: CubitScope(
          create: () => SplashCubit()..init(),
          builder: (context, cubit, state) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 88.w,
                    height: 88.w,
                    decoration: BoxDecoration(
                      color: colors.pRIMARY_brandClr,
                      borderRadius: BorderRadius.circular(24.r),
                    ),
                    child: Icon(
                      Icons.mosque_rounded,
                      size: 42.w,
                      color: Colors.white,
                    ),
                  ),
                  20.height,
                  CkText(
                    text: AppConstants.appName,
                    fontSize: 28,
                    fontWeight: FontWeight.w800,
                    textColor: colors.tEXT_dark,
                  ),
                  8.height,
                  CkText(
                    text: 'নামাজ, তাসবিহ, সিরাহ ও দৈনন্দিন আমল',
                    fontSize: 13,
                    textColor: colors.tEXT_sub,
                  ),
                  40.height,
                  if (state)
                    SizedBox(
                      width: 28.w,
                      height: 28.w,
                      child: CircularProgressIndicator(
                        color: colors.pRIMARY_brandClr,
                        strokeWidth: 2.4,
                      ),
                    ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
