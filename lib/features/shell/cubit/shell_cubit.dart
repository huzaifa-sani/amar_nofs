import 'package:cubit_template/config/bloc/safe_cubit.dart';
import 'package:cubit_template/core/constants/app_constants.dart';
import 'package:cubit_template/features/shell/cubit/shell_state.dart';

class ShellCubit extends SafeCubit<ShellState> {
  ShellCubit() : super(const ShellState(streakDays: AppConstants.defaultStreakDays));

  void selectTab(AppTab tab) => emit(state.copyWith(tab: tab));
}
