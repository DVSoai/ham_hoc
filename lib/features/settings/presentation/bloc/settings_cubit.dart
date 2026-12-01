import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../common/widgets/app_toast.dart';

import '../../../../shared/data/datasources/local_learning_preferences.dart';

import 'settings_state.dart';

class SettingsCubit extends Cubit<SettingsState> {
  SettingsCubit(this._preferences)
    : super(
        SettingsState(
          notifications: _preferences.reminders,
          sound: _preferences.sound,
        ),
      );

  final LocalLearningPreferences _preferences;

  Future<void> setNotifications(bool value) =>
      _save(() => _preferences.setReminders(value));

  Future<void> setSound(bool value) =>
      _save(() => _preferences.setSound(value));

  Future<void> _save(Future<void> Function() action) async {
    try {
      await action();
      if (!isClosed) {
        emit(
          state.copyWith(
            notifications: _preferences.reminders,
            sound: _preferences.sound,
          ),
        );
      }
    } catch (_) {
      AppToast.error('Không lưu được cài đặt. Vui lòng thử lại.');
    }
  }
}
