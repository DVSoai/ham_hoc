import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../shared/presentation/course/active_course_cubit.dart';

import '../models/learning_intent.dart';
import 'daily_goal_state.dart';

class DailyGoalCubit extends Cubit<DailyGoalState> {
  DailyGoalCubit(this._preferences)
    : super(
        DailyGoalState(
          xp: _preferences.preferences.settings.goalXp,
          reminder: _preferences.preferences.settings.reminders,
          hour: _preferences.preferences.settings.reminderMinutes ~/ 60,
          minute: _preferences.preferences.settings.reminderMinutes % 60,
        ),
      );

  final ActiveCourseCubit _preferences;

  Future<void> save({required bool xpSettings}) async {
    if (xpSettings) {
      await _preferences.setGoal(
        state.xp,
        state.hour * 60 + state.minute,
        state.reminder,
      );
    } else {
      await _preferences.completeOnboarding(state.intent.name);
    }
  }

  void selectIntent(LearningIntent intent) =>
      emit(state.copyWith(intent: intent));

  void selectXp(int xp) => emit(state.copyWith(xp: xp));

  void setReminder(bool enabled) => emit(state.copyWith(reminder: enabled));

  void setTime(int hour, int minute) =>
      emit(state.copyWith(hour: hour, minute: minute));
}
