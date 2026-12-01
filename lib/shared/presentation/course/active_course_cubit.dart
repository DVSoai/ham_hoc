import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/course.dart';
import '../../domain/repositories/learning_preferences_repository.dart';
import '../../domain/usecases/manage_learning_preferences.dart';

class ActiveCourseCubit extends Cubit<LearningPreferences> {
  ActiveCourseCubit(this._preferences) : super(_preferences.read());

  final ManageLearningPreferences _preferences;
  Course? _pendingCourse;

  void chooseCourse(Course course) {
    if (course.isAvailable) _pendingCourse = course;
  }

  Future<void> completeOnboarding(String goal) async {
    await _preferences.enroll(
      _pendingCourse ?? state.activeCourse.course,
      goal,
    );
    _pendingCourse = null;
    _refresh();
  }

  Future<void> setGoal(int xp, int minutes, bool reminders) async {
    await _preferences.setGoal(xp, minutes, reminders);
    _refresh();
  }

  Future<void> setReminders(bool value) async {
    await _preferences.setReminders(value);
    _refresh();
  }

  Future<void> setSound(bool value) async {
    await _preferences.setSound(value);
    _refresh();
  }

  void _refresh() {
    if (!isClosed) emit(_preferences.read());
  }
}
