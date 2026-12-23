import 'package:cubit_template/config/bloc/safe_cubit.dart';
import 'package:cubit_template/features/tasbih/cubit/tasbih_state.dart';
import 'package:cubit_template/features/tasbih/models/tasbih_phrase.dart';

class TasbihCubit extends SafeCubit<TasbihState> {
  TasbihCubit()
    : super(
        const TasbihState(
          phraseIndex: 0,
          count: 18,
          target: 33,
          todayTotal: 284,
          focusMode: false,
        ),
      );

  static const List<int> targets = [6, 12, 33, 34, 100];

  void increment() {
    final nextCount = state.count + 1;
    final reached = nextCount >= state.target;
    emit(
      state.copyWith(
        count: reached ? 0 : nextCount,
        todayTotal: state.todayTotal + 1,
        phraseIndex: reached
            ? (state.phraseIndex + 1) % TasbihCatalog.phrases.length
            : state.phraseIndex,
      ),
    );
  }

  void reset() => emit(state.copyWith(count: 0));

  void setTarget(int target) => emit(state.copyWith(target: target, count: 0));

  void nextPhrase() {
    emit(
      state.copyWith(
        phraseIndex: (state.phraseIndex + 1) % TasbihCatalog.phrases.length,
        count: 0,
      ),
    );
  }

  void toggleFocusMode() => emit(state.copyWith(focusMode: !state.focusMode));
}
