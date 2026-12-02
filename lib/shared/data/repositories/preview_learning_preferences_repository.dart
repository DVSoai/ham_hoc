import '../../domain/entities/learning_level.dart';
import 'package:injectable/injectable.dart';

import '../../domain/entities/active_course.dart';
import '../../domain/entities/course.dart';
import '../../domain/entities/enrollment.dart';
import '../../domain/repositories/learning_preferences_repository.dart';
import '../datasources/fake_learning_statistics_datasource.dart';
import '../datasources/local_learning_preferences.dart';

@LazySingleton(as: LearningPreferencesRepository)
class PreviewLearningPreferencesRepository
    implements LearningPreferencesRepository {
  PreviewLearningPreferencesRepository(this._local, this._statistics)
    : _preview = _buildPreview;

  PreviewLearningPreferencesRepository.preview(
    this._local,
    this._statistics,
    this._preview,
  );

  final LocalLearningPreferences _local;
  final FakeLearningStatisticsDatasource _statistics;
  final Course? _preview;

  static final _buildPreview = switch (const String.fromEnvironment(
    'HAM_HOC_PREVIEW_COURSE',
  )) {
    'vi-en' => Course.english,
    'vi-zh' => Course.chinese,
    _ => null,
  };

  @override
  Future<LearningPreferences> read() async {
    final course =
        _preview ??
        Course.values.firstWhere(
          (course) => course.isAvailable && course.code == _local.courseCode,
          orElse: () => Course.korean,
        );
    final sample = _statistics.enrollmentFor(course);
    return LearningPreferences(
      courseSelection: LearningCourseSelection(
        activeCourse: ActiveCourse(
          course: course,
          enrollment: Enrollment(
            courseCode: course.code,
            goal: _local.goalFor(course.code),
            startingLevel: LearningLevel.values.firstWhere(
              (level) => level.name == _local.levelFor(course.code),
              orElse: () => LearningLevel.l0,
            ),
            completedLessons: sample.completedLessons,
            learnedWords: sample.learnedWords,
          ),
        ),
        hasCompletedOnboarding:
            _preview != null || (_local.hasCompletedOnboarding ?? false),
      ),
      settings: LearningSettings(
        goalXp: _local.goalXp ?? 20,
        reminderMinutes: _local.reminderMinutes ?? 1200,
        reminders: _local.reminders ?? true,
        sound: _local.sound ?? true,
      ),
      statistics: _statistics.account,
    );
  }

  @override
  Future<void> enroll(
    Course course,
    String goal,
    LearningLevel startingLevel,
  ) async {
    if (!course.isAvailable) {
      throw ArgumentError.value(course, 'course', 'Course unavailable');
    }
    await _local.enroll(course.code, goal, startingLevel.name);
  }

  @override
  Future<void> setGoal(int xp, int minutes, bool reminders) =>
      _local.setGoal(xp, minutes, reminders);

  @override
  Future<void> setReminders(bool value) => _local.setReminders(value);

  @override
  Future<void> setSound(bool value) => _local.setSound(value);
}
