import 'package:equatable/equatable.dart';

import '../models/learning_intent.dart';

final class DailyGoalState extends Equatable {
  const DailyGoalState({
    this.xp = 20,
    this.reminder = true,
    this.hour = 20,
    this.minute = 0,
    this.intent = LearningIntent.communication,
  });

  final int xp;
  final bool reminder;
  final int hour;
  final int minute;
  final LearningIntent intent;

  DailyGoalState copyWith({
    int? xp,
    bool? reminder,
    int? hour,
    int? minute,
    LearningIntent? intent,
  }) => DailyGoalState(
    xp: xp ?? this.xp,
    reminder: reminder ?? this.reminder,
    hour: hour ?? this.hour,
    minute: minute ?? this.minute,
    intent: intent ?? this.intent,
  );

  @override
  List<Object?> get props => [xp, reminder, hour, minute, intent];
}
