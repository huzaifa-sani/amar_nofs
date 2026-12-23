import 'package:equatable/equatable.dart';

enum AppTab { namaz, report, tasbih, seerah, tools }

class ShellState extends Equatable {
  const ShellState({
    this.tab = AppTab.namaz,
    this.streakDays = 12,
  });

  final AppTab tab;
  final int streakDays;

  ShellState copyWith({AppTab? tab, int? streakDays}) {
    return ShellState(
      tab: tab ?? this.tab,
      streakDays: streakDays ?? this.streakDays,
    );
  }

  @override
  List<Object?> get props => [tab, streakDays];
}
