import 'package:equatable/equatable.dart';

final class DailyGoalState extends Equatable {
  const DailyGoalState({
    this.xp = 20,
    this.reminder = true,
    this.hour = 20,
    this.minute = 0,
  });

  final int xp;
  final bool reminder;
  final int hour;
  final int minute;

  DailyGoalState copyWith({int? xp, bool? reminder, int? hour, int? minute}) =>
      DailyGoalState(
        xp: xp ?? this.xp,
        reminder: reminder ?? this.reminder,
        hour: hour ?? this.hour,
        minute: minute ?? this.minute,
      );

  @override
  List<Object?> get props => [xp, reminder, hour, minute];
}
