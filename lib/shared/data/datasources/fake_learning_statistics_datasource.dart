import '../../domain/repositories/learning_resources_repository.dart';
import 'package:injectable/injectable.dart';

import '../../domain/entities/course.dart';
import '../../domain/entities/enrollment.dart';
import '../../domain/entities/learning_preferences.dart';

@lazySingleton
class FakeLearningStatisticsDatasource implements LearningResourcesRepository {
  static const _maxHearts = 5;
  int _hearts = _maxHearts;
  int _gems = 120;
  int _xp = 120;
  int _streak = 3;
  DateTime? _lastLessonDay;

  @override
  void awardLessonXp(int xp) {
    _xp += xp;
    final now = DateTime.now();
    final today = DateTime.utc(now.year, now.month, now.day);
    final lastDay = _lastLessonDay;
    if (lastDay != null && today != lastDay) {
      _streak = today.difference(lastDay).inDays == 1 ? _streak + 1 : 1;
    }
    _lastLessonDay = today;
  }

  @override
  int get hearts => _hearts;

  @override
  int get gems => _gems;

  @override
  void loseHeart() => _hearts = (_hearts - 1).clamp(0, _maxHearts);

  @override
  void refillHearts() => _hearts = _maxHearts;

  @override
  bool purchaseHearts(int cost) {
    if (_hearts != 0 || cost <= 0 || _gems < cost) return false;
    _gems -= cost;
    refillHearts();
    return true;
  }

  LearningStatistics get account =>
      LearningStatistics(accountXp: _xp, streakDays: _streak);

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
