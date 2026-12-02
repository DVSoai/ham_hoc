import 'package:injectable/injectable.dart';

import '../../domain/entities/course.dart';
import '../../domain/entities/enrollment.dart';
import '../../domain/entities/learning_preferences.dart';

@lazySingleton
class FakeLearningStatisticsDatasource {
  const FakeLearningStatisticsDatasource();

  LearningStatistics get account =>
      const LearningStatistics(accountXp: 120, streakDays: 3);

  Enrollment enrollmentFor(Course course) =>
      _sampleEnrollments[course] ??
      Enrollment(courseCode: course.code, completedLessons: 0, learnedWords: 0);
}

const _sampleEnrollments = {
  Course.korean: Enrollment(
    courseCode: 'vi-ko',
    completedLessons: 1,
    learnedWords: 12,
  ),
};
