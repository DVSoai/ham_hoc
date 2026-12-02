import '../entities/course.dart';
import '../entities/learning_preferences.dart';

export '../entities/learning_preferences.dart';

abstract interface class LearningPreferencesRepository {
  Future<LearningPreferences> read();
  Future<void> enroll(Course course, String goal);
  Future<void> setGoal(int xp, int minutes, bool reminders);
  Future<void> setReminders(bool value);
  Future<void> setSound(bool value);
}
