import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../domain/entities/active_course.dart';
import '../../domain/entities/course.dart';
import '../../domain/entities/enrollment.dart';
import '../../domain/repositories/learning_preferences_repository.dart';

@LazySingleton(as: LearningPreferencesRepository)
class LocalLearningPreferences implements LearningPreferencesRepository {
  LocalLearningPreferences(this._preferences) : _preview = _buildPreview;

  LocalLearningPreferences.preview(this._preferences, this._preview);

  final SharedPreferences _preferences;
  final Course? _preview;

  static final _buildPreview = switch (const String.fromEnvironment(
    'HAM_HOC_PREVIEW_COURSE',
  )) {
    'vi-en' => Course.english,
    'vi-zh' => Course.chinese,
    _ => null,
  };

  @override
  LearningPreferences read() {
    final code = _preferences.getString('learning.course');
    final course =
        _preview ??
        Course.values.firstWhere(
          (course) => course.isAvailable && course.code == code,
          orElse: () => Course.korean,
        );
    final enrollment = _sampleEnrollments[course];
    return LearningPreferences(
      activeCourse: ActiveCourse(
        course: course,
        enrollment: Enrollment(
          courseCode: course.code,
          goal: _preferences.getString('learning.goal.${course.code}'),
          completedLessons: enrollment?.completedLessons ?? 0,
          learnedWords: enrollment?.learnedWords ?? 0,
        ),
      ),
      hasCompletedOnboarding:
          _preview != null ||
          (_preferences.getBool('learning.onboarded') ?? false),
      goalXp: _preferences.getInt('learning.goalXp') ?? 20,
      reminderMinutes: _preferences.getInt('learning.reminderMinutes') ?? 1200,
      reminders: _preferences.getBool('learning.reminders') ?? true,
      sound: _preferences.getBool('learning.sound') ?? true,
      accountXp: 120,
      streakDays: 3,
    );
  }

  @override
  Future<void> enroll(Course course, String goal) async {
    if (!course.isAvailable) {
      throw ArgumentError.value(course, 'course', 'Course unavailable');
    }
    await _save(_preferences.setString('learning.goal.${course.code}', goal));
    await _save(_preferences.setString('learning.course', course.code));
    await _save(_preferences.setBool('learning.onboarded', true));
  }

  @override
  Future<void> setGoal(int xp, int minutes, bool reminders) async {
    await _save(_preferences.setInt('learning.goalXp', xp));
    await _save(_preferences.setInt('learning.reminderMinutes', minutes));
    await setReminders(reminders);
  }

  @override
  Future<void> setReminders(bool value) =>
      _save(_preferences.setBool('learning.reminders', value));

  @override
  Future<void> setSound(bool value) =>
      _save(_preferences.setBool('learning.sound', value));

  Future<void> _save(Future<bool> result) async {
    if (!await result) throw StateError('Could not save learning preferences');
  }
}

const _sampleEnrollments = {
  Course.korean: Enrollment(
    courseCode: 'vi-ko',
    completedLessons: 1,
    learnedWords: 12,
  ),
};
