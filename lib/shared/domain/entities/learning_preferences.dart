import 'active_course.dart';

final class LearningPreferences {
  const LearningPreferences({
    required this.courseSelection,
    required this.settings,
    required this.statistics,
  });

  final LearningCourseSelection courseSelection;
  final LearningSettings settings;
  final LearningStatistics statistics;
}

final class LearningCourseSelection {
  const LearningCourseSelection({
    required this.activeCourse,
    required this.hasCompletedOnboarding,
  });

  final ActiveCourse activeCourse;
  final bool hasCompletedOnboarding;
}

final class LearningSettings {
  const LearningSettings({
    required this.goalXp,
    required this.reminderMinutes,
    required this.reminders,
    required this.sound,
  });

  final int goalXp;
  final int reminderMinutes;
  final bool reminders;
  final bool sound;
}

final class LearningStatistics {
  const LearningStatistics({required this.accountXp, required this.streakDays});

  final int accountXp;
  final int streakDays;
}
