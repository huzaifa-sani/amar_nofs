import 'package:auto_route/annotations.dart';
import 'package:cubit_template/config/theme/cubit/theme_cubit.dart';
import 'package:cubit_template/core/widgets/dotted_page_background.dart';
import 'package:cubit_template/features/namaz/cubit/namaz_cubit.dart';
import 'package:cubit_template/features/namaz/screens/namaz_screen.dart';
import 'package:cubit_template/features/report/cubit/report_cubit.dart';
import 'package:cubit_template/features/report/screens/report_screen.dart';
import 'package:cubit_template/features/seerah/cubit/seerah_cubit.dart';
import 'package:cubit_template/features/seerah/screens/seerah_screen.dart';
import 'package:cubit_template/features/shell/cubit/shell_cubit.dart';
import 'package:cubit_template/features/shell/cubit/shell_state.dart';
import 'package:cubit_template/features/shell/widgets/amar_nafs_app_bar.dart';
import 'package:cubit_template/features/shell/widgets/amar_nafs_bottom_nav.dart';
import 'package:cubit_template/features/tasbih/cubit/tasbih_cubit.dart';
import 'package:cubit_template/features/tasbih/screens/tasbih_screen.dart';
import 'package:cubit_template/features/tools/screens/tools_screen.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

@RoutePage()
class MainShellScreen extends StatelessWidget {
  const MainShellScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => ShellCubit()),
        BlocProvider(create: (_) => NamazCubit()),
        BlocProvider(create: (_) => TasbihCubit()),
        BlocProvider(create: (_) => ReportCubit()),
        BlocProvider(create: (_) => SeerahCubit()),
      ],
      child: const _MainShellView(),
    );
  }
}

class _MainShellView extends StatelessWidget {
  const _MainShellView();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ShellCubit, ShellState>(
      builder: (context, shell) {
        final themeMode = context.watch<ThemeCubit>().state;
        return Scaffold(
          appBar: AmarNafsAppBar(
            streakDays: shell.streakDays,
            isDark: themeMode == ThemeMode.dark,
            onThemeToggle: context.read<ThemeCubit>().toggleTheme,
          ),
          body: DottedPageBackground(
            child: IndexedStack(
              index: shell.tab.index,
              children: const [
                NamazScreen(),
                ReportScreen(),
                TasbihScreen(),
                SeerahScreen(),
                ToolsScreen(),
              ],
            ),
          ),
          bottomNavigationBar: AmarNafsBottomNav(
            current: shell.tab,
            onChanged: context.read<ShellCubit>().selectTab,
          ),
        );
      },
    );
  }
}
