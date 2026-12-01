import 'package:flutter_bloc/flutter_bloc.dart';

import 'daily_goal_state.dart';

class DailyGoalCubit extends Cubit<DailyGoalState> {
  DailyGoalCubit() : super(const DailyGoalState());

  void selectXp(int xp) => emit(state.copyWith(xp: xp));

  void setReminder(bool enabled) => emit(state.copyWith(reminder: enabled));

  void setTime(int hour, int minute) =>
      emit(state.copyWith(hour: hour, minute: minute));
}
