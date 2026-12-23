import 'package:cubit_template/features/seerah/data/seerah_catalog.dart';
import 'package:cubit_template/features/seerah/models/seerah_chapter.dart';
import 'package:equatable/equatable.dart';

class SeerahState extends Equatable {
  const SeerahState({
    required this.currentIndex,
    required this.completedIds,
    this.selectedOption,
    this.answered = false,
  });

  final int currentIndex;
  final Set<String> completedIds;
  final int? selectedOption;
  final bool answered;

  SeerahChapter get chapter => SeerahCatalog.chapters[currentIndex];

  bool get isCorrect => selectedOption == chapter.quiz.correctIndex;

  SeerahState copyWith({
    int? currentIndex,
    Set<String>? completedIds,
    int? selectedOption,
    bool? answered,
    bool clearSelection = false,
  }) {
    return SeerahState(
      currentIndex: currentIndex ?? this.currentIndex,
      completedIds: completedIds ?? this.completedIds,
      selectedOption: clearSelection ? null : selectedOption ?? this.selectedOption,
      answered: answered ?? this.answered,
    );
  }

  @override
  List<Object?> get props => [currentIndex, completedIds, selectedOption, answered];
}
