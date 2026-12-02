import '../../domain/entities/learning_level.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/course.dart';
import '../../domain/entities/learning_preferences.dart';
import '../../domain/usecases/manage_learning_preferences.dart';
import 'active_course_state.dart';

class ActiveCourseCubit extends Cubit<ActiveCourseState> {
  ActiveCourseCubit(this._preferences)
    : super(const ActiveCourseState.loading());

  final ManageLearningPreferences _preferences;
  Course? _pendingCourse;
  LearningLevel? _pendingLevel;

  void chooseStartingLevel(LearningLevel level) => _pendingLevel = level;
  int _readVersion = 0;
  bool _loading = false;

  /// Screens are mounted after the initial preferences load.
  LearningPreferences get preferences => state.preferences!;

  Future<void> load() async {
    if (state.preferences != null || _loading || isClosed) return;
    _loading = true;
    emit(const ActiveCourseState.loading());
    try {
      await _refresh();
    } catch (_) {
      if (!isClosed) emit(const ActiveCourseState.failure());
    } finally {
      _loading = false;
    }
  }

  void chooseCourse(Course course) {
    if (course.isAvailable) _pendingCourse = course;
  }

  Future<void> completeOnboarding(String goal) async {
    await _preferences.enroll(
      _pendingCourse ?? preferences.courseSelection.activeCourse.course,
      goal,
      _pendingLevel ??
          preferences.courseSelection.activeCourse.enrollment.startingLevel,
    );
    _pendingCourse = null;
    _pendingLevel = null;
    await _refresh();
  }

  Future<void> setGoal(int xp, int minutes, bool reminders) async {
    await _preferences.setGoal(xp, minutes, reminders);
    await _refresh();
  }

  Future<void> setReminders(bool value) async {
    await _preferences.setReminders(value);
    await _refresh();
  }

  Future<void> setSound(bool value) async {
    await _preferences.setSound(value);
    await _refresh();
  }

  Future<void> refreshStatistics() => _refresh();

  Future<void> _refresh() async {
    final version = ++_readVersion;
    final next = await _preferences.read();
    if (!isClosed && version == _readVersion) {
      emit(ActiveCourseState.ready(next));
    }
  }
}
