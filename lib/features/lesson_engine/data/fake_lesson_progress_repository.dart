import '../../../shared/domain/repositories/learning_resources_repository.dart';
import '../domain/lesson.dart';

final class FakeLessonProgressRepository implements LessonProgressRepository {
  FakeLessonProgressRepository(this._resources);

  final LearningResourcesRepository _resources;
  final attempts = <LessonAttempt>[];
  final reviewQueue = <String, Set<String>>{};

  @override
  void record(LessonAttempt attempt) => attempts.add(attempt);

  @override
  void complete(LessonCompletion completion) {
    final course = completion.lesson.address.course.code;
    reviewQueue
        .putIfAbsent(course, () => {})
        .addAll(completion.lesson.introduces);
    _resources.awardLessonXp(completion.xp);
  }
}
