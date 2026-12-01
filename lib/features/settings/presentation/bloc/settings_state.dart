import 'package:equatable/equatable.dart';

final class SettingsState extends Equatable {
  const SettingsState({this.notifications = true, this.sound = true});
  final bool notifications;
  final bool sound;

  SettingsState copyWith({bool? notifications, bool? sound}) => SettingsState(
    notifications: notifications ?? this.notifications,
    sound: sound ?? this.sound,
  );

  @override
  List<Object?> get props => [notifications, sound];
}
