import '../entities/active_course.dart';
import '../entities/course.dart';

final class LearningPreferences {
  const LearningPreferences({
    required this.activeCourse,
    required this.hasCompletedOnboarding,
    required this.goalXp,
    required this.reminderMinutes,
    required this.reminders,
    required this.sound,
    required this.accountXp,
    required this.streakDays,
  });

  final ActiveCourse activeCourse;
  final bool hasCompletedOnboarding;
  final int goalXp;
  final int reminderMinutes;
  final bool reminders;
  final bool sound;
  final int accountXp;
  final int streakDays;
}

abstract interface class LearningPreferencesRepository {
  LearningPreferences read();
  Future<void> enroll(Course course, String goal);
  Future<void> setGoal(int xp, int minutes, bool reminders);
  Future<void> setReminders(bool value);
  Future<void> setSound(bool value);
}
