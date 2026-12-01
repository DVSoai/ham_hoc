import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../domain/entities/course_language.dart';

@lazySingleton
class LocalLearningPreferences extends ChangeNotifier {
  LocalLearningPreferences(this._preferences);

  final SharedPreferences _preferences;

  bool get hasCompletedOnboarding =>
      _preferences.getBool('learning.onboarded') ?? false;

  CourseLanguage get language => CourseLanguage.values.firstWhere(
    (language) =>
        language.isAvailable &&
        language.name == _preferences.getString('learning.language'),
    orElse: () => CourseLanguage.korean,
  );

  int get goalXp => _preferences.getInt('learning.goalXp') ?? 20;
  int get reminderMinutes =>
      _preferences.getInt('learning.reminderMinutes') ?? 1200;
  bool get reminders => _preferences.getBool('learning.reminders') ?? true;
  bool get sound => _preferences.getBool('learning.sound') ?? true;

  Future<void> setLanguage(CourseLanguage value) async {
    if (!value.isAvailable) {
      throw ArgumentError.value(value, 'value', 'Course unavailable');
    }
    await _save(_preferences.setString('learning.language', value.name));
  }

  Future<void> completeOnboarding() =>
      _save(_preferences.setBool('learning.onboarded', true));

  Future<void> setGoal(int xp, int minutes, bool reminder) async {
    await _save(_preferences.setInt('learning.goalXp', xp));
    await _save(_preferences.setInt('learning.reminderMinutes', minutes));
    await setReminders(reminder);
  }

  Future<void> setReminders(bool value) =>
      _save(_preferences.setBool('learning.reminders', value));

  Future<void> setSound(bool value) =>
      _save(_preferences.setBool('learning.sound', value));

  Future<void> _save(Future<bool> result) async {
    if (!await result) throw StateError('Could not save learning preferences');
    notifyListeners();
  }
}
