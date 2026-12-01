import 'package:flutter_bloc/flutter_bloc.dart';

import 'settings_state.dart';

class SettingsCubit extends Cubit<SettingsState> {
  SettingsCubit() : super(const SettingsState());

  void setNotifications(bool value) =>
      emit(state.copyWith(notifications: value));
  void setSound(bool value) => emit(state.copyWith(sound: value));
}
