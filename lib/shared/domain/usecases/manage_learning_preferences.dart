import '../entities/learning_level.dart';
import '../entities/course.dart';
import '../repositories/learning_preferences_repository.dart';

final class ManageLearningPreferences {
  const ManageLearningPreferences(this._repository);

  final LearningPreferencesRepository _repository;

  Future<LearningPreferences> read() => _repository.read();
  Future<void> enroll(
    Course course,
    String goal,
    LearningLevel startingLevel,
  ) => _repository.enroll(course, goal, startingLevel);
  Future<void> setGoal(int xp, int minutes, bool reminders) =>
      _repository.setGoal(xp, minutes, reminders);
  Future<void> setReminders(bool value) => _repository.setReminders(value);
  Future<void> setSound(bool value) => _repository.setSound(value);
}
