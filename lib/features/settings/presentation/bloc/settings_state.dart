import 'package:equatable/equatable.dart';

final class SettingsState extends Equatable {
  const SettingsState({
    this.notifications = true,
    this.sound = true,
    this.saveFailed = false,
  });
  final bool notifications;
  final bool sound;
  final bool saveFailed;

  SettingsState copyWith({
    bool? notifications,
    bool? sound,
    bool saveFailed = false,
  }) => SettingsState(
    notifications: notifications ?? this.notifications,
    sound: sound ?? this.sound,
    saveFailed: saveFailed,
  );

  @override
  List<Object?> get props => [notifications, sound, saveFailed];
}
