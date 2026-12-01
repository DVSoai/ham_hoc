import 'package:flutter_bloc/flutter_bloc.dart';

import '../models/learning_intent.dart';
import 'daily_goal_state.dart';

class DailyGoalCubit extends Cubit<DailyGoalState> {
  DailyGoalCubit() : super(const DailyGoalState());

  void selectIntent(LearningIntent intent) =>
      emit(state.copyWith(intent: intent));

  void selectXp(int xp) => emit(state.copyWith(xp: xp));

  void setReminder(bool enabled) => emit(state.copyWith(reminder: enabled));

  void setTime(int hour, int minute) =>
      emit(state.copyWith(hour: hour, minute: minute));
}
