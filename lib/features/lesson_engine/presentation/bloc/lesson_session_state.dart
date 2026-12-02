import '../../domain/answer_tolerance.dart';
import '../../domain/lesson.dart';

enum LessonSessionStatus {
  loading,
  catalog,
  unavailable,
  failed,
  running,
  feedback,
  outOfHearts,
  completed,
}

enum LessonAudioStatus { idle, playing, failed }

final class LessonSessionState {
  const LessonSessionState({
    this.status = LessonSessionStatus.loading,
    this.lesson,
    this.unit,
    this.exerciseIndex = 0,
    this.attemptNumber = 0,
    this.response,
    this.verdict,
    this.hearts = 0,
    this.gems = 0,
    this.audio = LessonAudioStatus.idle,
    this.completion,
  });

  final LessonSessionStatus status;
  final Lesson? lesson;
  final LessonUnit? unit;
  final int exerciseIndex;
  final int attemptNumber;
  final Object? response;
  final AnswerVerdict? verdict;
  final int hearts;
  final int gems;
  final LessonAudioStatus audio;
  final LessonCompletion? completion;

  LessonSessionState withAudio(LessonAudioStatus audio) => LessonSessionState(
    status: status,
    lesson: lesson,
    unit: unit,
    exerciseIndex: exerciseIndex,
    attemptNumber: attemptNumber,
    response: response,
    verdict: verdict,
    hearts: hearts,
    gems: gems,
    audio: audio,
    completion: completion,
  );
}
