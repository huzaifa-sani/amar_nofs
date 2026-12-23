import 'package:cubit_template/config/bloc/safe_cubit.dart';
import 'package:cubit_template/features/seerah/cubit/seerah_state.dart';
import 'package:cubit_template/features/seerah/data/seerah_catalog.dart';

class SeerahCubit extends SafeCubit<SeerahState> {
  SeerahCubit()
    : super(
        const SeerahState(
          currentIndex: 0,
          completedIds: {},
        ),
      );

  void openChapter(int index) {
    emit(
      state.copyWith(
        currentIndex: index,
        answered: false,
        clearSelection: true,
      ),
    );
  }

  void answer(int optionIndex) {
    if (state.answered) return;
    final completed = Set<String>.from(state.completedIds);
    if (optionIndex == state.chapter.quiz.correctIndex) {
      completed.add(state.chapter.id);
    }
    emit(
      state.copyWith(
        selectedOption: optionIndex,
        answered: true,
        completedIds: completed,
      ),
    );
  }

  void nextChapter() {
    final next = (state.currentIndex + 1).clamp(0, SeerahCatalog.chapters.length - 1);
    openChapter(next);
  }
}
