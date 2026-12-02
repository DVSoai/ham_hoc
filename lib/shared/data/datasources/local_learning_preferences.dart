import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

@lazySingleton
class LocalLearningPreferences {
  LocalLearningPreferences(this._preferences);

  final SharedPreferences _preferences;

  String? get courseCode => _preferences.getString('learning.course');
  bool? get hasCompletedOnboarding =>
      _preferences.getBool('learning.onboarded');
  String? goalFor(String courseCode) =>
      _preferences.getString('learning.goal.$courseCode');

  String? levelFor(String courseCode) =>
      _preferences.getString('learning.level.$courseCode');

  int? get goalXp => _preferences.getInt('learning.goalXp');
  int? get reminderMinutes => _preferences.getInt('learning.reminderMinutes');
  bool? get reminders => _preferences.getBool('learning.reminders');
  bool? get sound => _preferences.getBool('learning.sound');

  Future<void> enroll(
    String courseCode,
    String goal,
    String startingLevel,
  ) async {
    await _save(_preferences.setString('learning.goal.$courseCode', goal));
    await _save(_preferences.setString('learning.course', courseCode));
    await _save(
      _preferences.setString('learning.level.$courseCode', startingLevel),
    );
    await _save(_preferences.setBool('learning.onboarded', true));
  }

  Future<void> setGoal(int xp, int minutes, bool reminders) async {
    await _save(_preferences.setInt('learning.goalXp', xp));
    await _save(_preferences.setInt('learning.reminderMinutes', minutes));
    await setReminders(reminders);
  }

  Future<void> setReminders(bool value) =>
      _save(_preferences.setBool('learning.reminders', value));

  Future<void> setSound(bool value) =>
      _save(_preferences.setBool('learning.sound', value));

  Future<void> _save(Future<bool> result) async {
    if (!await result) throw StateError('Could not save learning preferences');
  }
}
