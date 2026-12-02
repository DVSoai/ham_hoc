import '../../domain/entities/learning_preferences.dart';

final class ActiveCourseState {
  const ActiveCourseState.loading() : preferences = null, failed = false;
  const ActiveCourseState.failure() : preferences = null, failed = true;
  const ActiveCourseState.ready(this.preferences) : failed = false;

  final LearningPreferences? preferences;
  final bool failed;
}
