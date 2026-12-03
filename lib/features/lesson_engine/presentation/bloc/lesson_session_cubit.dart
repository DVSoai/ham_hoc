import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../shared/domain/repositories/learning_resources_repository.dart';
import '../../domain/answer_tolerance.dart';
import '../../domain/exercise.dart';
import '../../domain/lesson.dart';
import 'lesson_session_state.dart';

final class LessonSessionCubit extends Cubit<LessonSessionState> {
  LessonSessionCubit(
    this._repository,
    this._resources,
    this._audio,
    this._progress,
  ) : super(const LessonSessionState());

  final LessonRepository _repository;
  final LearningResourcesRepository _resources;
  final LessonAudioService _audio;
  final LessonProgressRepository _progress;
  final _pending = <int>[];
  final _attempts = <LessonAttempt>[];
  Lesson? _lesson;
  int _index = 0;
  int _attemptNumber = 0;
  int _loadRequest = 0;
  int _audioRequest = 0;
  bool _madeMistake = false;
  bool _advanceAfterRefill = false;

  Future<void> load(LessonAddress address) async {
    final request = ++_loadRequest;
    _audioRequest++;
    emit(const LessonSessionState());
    try {
      if (address.lesson == 0) {
        final unit = await _repository.unit(address);
        if (isClosed || request != _loadRequest) return;
        emit(
          LessonSessionState(
            status: unit == null
                ? LessonSessionStatus.unavailable
                : LessonSessionStatus.catalog,
            unit: unit,
            hearts: _resources.hearts,
            gems: _resources.gems,
          ),
        );
        return;
      }
      final lesson = await _repository.load(address);
      if (isClosed || request != _loadRequest) return;
      start(lesson);
    } catch (error, stack) {
      if (isClosed || request != _loadRequest) return;
      addError(error, stack);
      _emit(LessonSessionStatus.failed);
    }
  }

  void start(Lesson? lesson) {
    _lesson = lesson;
    _index = 0;
    _attemptNumber = 0;
    _pending.clear();
    _attempts.clear();
    _madeMistake = false;
    _advanceAfterRefill = false;
    if (lesson == null || lesson.exercises.isEmpty) {
      _emit(LessonSessionStatus.unavailable);
      return;
    }
    _pending.addAll(Iterable<int>.generate(lesson.exercises.length));
    if (_resources.hearts == 0) {
      _emit(LessonSessionStatus.outOfHearts);
    } else {
      _next();
    }
  }

  void select(Object? response) {
    if (state.status != LessonSessionStatus.running) return;
    _emit(LessonSessionStatus.running, response: response, audio: state.audio);
  }

  void submit([Object? answer]) {
    final lesson = _lesson;
    if (state.status != LessonSessionStatus.running || lesson == null) return;
    final exercise = lesson.exercises[_index];
    final response = answer ?? state.response;
    final selfAssessed = exercise.metadata.kind == ExerciseKind.speakRepeat;
    if (!exercise.graded) {
      if (selfAssessed) _record(exercise, null, selfAssessed: true);
      _next();
      return;
    }
    if (response == null) return;
    final verdict = exercise.grade(response, lesson.address.course.targetLang);
    final correct = verdict != AnswerVerdict.wrong;
    _record(exercise, correct);
    if (!correct) {
      _madeMistake = true;
      _resources.loseHeart();
      if (lesson.retryWrong) _pending.add(_index);
    }
    _audioRequest++;
    _emit(LessonSessionStatus.feedback, verdict: verdict, response: response);
    final audio = exercise.metadata.answerAudio;
    if (verdict == AnswerVerdict.correct && audio != null) {
      unawaited(_play(audio, status: LessonSessionStatus.feedback));
    }
  }

  void continueAfterFeedback() {
    if (state.status != LessonSessionStatus.feedback) return;
    if (_resources.hearts == 0) {
      _advanceAfterRefill = true;
      _emit(LessonSessionStatus.outOfHearts);
    } else {
      _next();
    }
  }

  bool purchaseHearts() {
    if (state.status != LessonSessionStatus.outOfHearts ||
        !_resources.purchaseHearts(50)) {
      return false;
    }
    _resume();
    return true;
  }

  void refillAfterReview() {
    if (state.status != LessonSessionStatus.outOfHearts) return;
    _resources.refillHearts();
    _resume();
  }

  void _resume() {
    if (_advanceAfterRefill || _attemptNumber == 0) {
      _advanceAfterRefill = false;
      _next();
    }
  }

  Future<void> play(ExerciseAudio audio, {bool slow = false}) =>
      _play(audio, slow: slow, status: LessonSessionStatus.running);

  Future<void> _play(
    ExerciseAudio audio, {
    bool slow = false,
    required LessonSessionStatus status,
  }) async {
    if (state.audio == LessonAudioStatus.playing || state.status != status) {
      return;
    }
    final request = ++_audioRequest;
    emit(state.withAudio(LessonAudioStatus.playing));
    var played = false;
    try {
      played = await _audio.play(audio, slow: slow);
    } catch (_) {
      // Represent failed platform playback in session state so it can be retried.
    }
    if (isClosed || request != _audioRequest || state.status != status) {
      return;
    }
    emit(
      state.withAudio(
        played ? LessonAudioStatus.idle : LessonAudioStatus.failed,
      ),
    );
  }

  void _record(Exercise exercise, bool? correct, {bool selfAssessed = false}) {
    final targets = exercise.metadata.practices;
    final time = DateTime.now();
    for (final target in targets.isEmpty && selfAssessed ? [''] : targets) {
      final attempt = LessonAttempt(
        _lesson!.address,
        exercise.metadata.id,
        target,
        correct,
        time,
        selfAssessed: selfAssessed,
      );
      _attempts.add(attempt);
      _progress.record(attempt);
    }
  }

  void _next() {
    _audioRequest++;
    final lesson = _lesson!;
    if (_pending.isEmpty) {
      final xp = switch (lesson.kind) {
        'checkpoint' => 20,
        'review' =>
          _attempts
              .where((attempt) => attempt.correct != null)
              .map((attempt) => attempt.targetId)
              .toSet()
              .length,
        _ => _madeMistake ? 10 : 15,
      };
      final completion = LessonCompletion(
        lesson,
        xp,
        List.unmodifiable(_attempts),
      );
      _progress.complete(completion);
      _emit(LessonSessionStatus.completed, completion: completion);
      return;
    }
    _index = _pending.removeAt(0);
    _attemptNumber++;
    _emit(LessonSessionStatus.running);
  }

  void _emit(
    LessonSessionStatus status, {
    Object? response,
    AnswerVerdict? verdict,
    LessonCompletion? completion,
    LessonAudioStatus audio = LessonAudioStatus.idle,
  }) => emit(
    LessonSessionState(
      status: status,
      lesson: _lesson,
      exerciseIndex: _index,
      attemptNumber: _attemptNumber,
      response: response,
      verdict: verdict,
      hearts: _resources.hearts,
      gems: _resources.gems,
      audio: audio,
      completion: completion,
    ),
  );
}
