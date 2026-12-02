import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../shared/presentation/course/active_course_cubit.dart';

import 'settings_state.dart';

class SettingsCubit extends Cubit<SettingsState> {
  SettingsCubit(this._preferences)
    : super(
        SettingsState(
          notifications: _preferences.preferences.settings.reminders,
          sound: _preferences.preferences.settings.sound,
        ),
      );

  final ActiveCourseCubit _preferences;

  Future<void> setNotifications(bool value) =>
      _save(() => _preferences.setReminders(value));

  Future<void> setSound(bool value) =>
      _save(() => _preferences.setSound(value));

  Future<void> _save(Future<void> Function() action) async {
    if (!isClosed) emit(state.copyWith());
    try {
      await action();
      if (!isClosed) {
        emit(
          state.copyWith(
            notifications: _preferences.preferences.settings.reminders,
            sound: _preferences.preferences.settings.sound,
          ),
        );
      }
    } catch (_) {
      if (!isClosed) emit(state.copyWith(saveFailed: true));
    }
  }
}
