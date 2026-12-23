import 'package:cubit_template/features/tasbih/models/tasbih_phrase.dart';
import 'package:equatable/equatable.dart';

class TasbihState extends Equatable {
  const TasbihState({
    required this.phraseIndex,
    required this.count,
    required this.target,
    required this.todayTotal,
    required this.focusMode,
  });

  final int phraseIndex;
  final int count;
  final int target;
  final int todayTotal;
  final bool focusMode;

  TasbihPhrase get phrase => TasbihCatalog.phrases[phraseIndex];

  TasbihState copyWith({
    int? phraseIndex,
    int? count,
    int? target,
    int? todayTotal,
    bool? focusMode,
  }) {
    return TasbihState(
      phraseIndex: phraseIndex ?? this.phraseIndex,
      count: count ?? this.count,
      target: target ?? this.target,
      todayTotal: todayTotal ?? this.todayTotal,
      focusMode: focusMode ?? this.focusMode,
    );
  }

  @override
  List<Object?> get props => [phraseIndex, count, target, todayTotal, focusMode];
}
