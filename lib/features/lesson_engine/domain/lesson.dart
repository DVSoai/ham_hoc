import '../../../shared/domain/entities/course.dart';
import 'exercise.dart';

final class LessonAddress {
  const LessonAddress(
    this.course, {
    required this.level,
    this.unit = 1,
    this.lesson = 1,
  });
  final Course course;
  final String level;
  final int unit;
  final int lesson;
}

final class LessonListing {
  const LessonListing(this.order, this.title, this.status, this.file);
  final int order;
  final String title;
  final String status;
  final String? file;
  bool get available => status != 'planned' && file != null;
}

final class LessonUnit {
  const LessonUnit(this.title, this.lessons);
  final String title;
  final List<LessonListing> lessons;
}

final class Lesson {
  const Lesson(
    this.address,
    this.unitTitle,
    this.title,
    this.kind,
    this.exercises, {
    this.retryWrong = true,
    this.introduces = const [],
  });
  final LessonAddress address;
  final String unitTitle;
  final String title;
  final String kind;
  final List<Exercise> exercises;
  final bool retryWrong;
  final List<String> introduces;
}

abstract interface class LessonRepository {
  Future<LessonUnit?> unit(LessonAddress address);
  Future<Lesson?> load(LessonAddress address);
}

abstract interface class LessonAudioService {
  Future<bool> play(ExerciseAudio audio, {bool slow = false});
}

final class LessonAttempt {
  const LessonAttempt(
    this.address,
    this.exerciseId,
    this.targetId,
    this.correct,
    this.time, {
    this.selfAssessed = false,
  });
  final LessonAddress address;
  final String exerciseId;
  final String targetId;
  final bool? correct;
  final DateTime time;
  final bool selfAssessed;
}

final class LessonCompletion {
  const LessonCompletion(this.lesson, this.xp, this.attempts);
  final Lesson lesson;
  final int xp;
  final List<LessonAttempt> attempts;
}

abstract interface class LessonProgressRepository {
  void record(LessonAttempt attempt);
  void complete(LessonCompletion completion);
}
