import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/lesson_player_content.dart';
import 'lesson_player_state.dart';

class LessonPlayerCubit extends Cubit<LessonPlayerState> {
  LessonPlayerCubit() : super(const LessonPlayerState());

  static const refillCost = 50;
  static const maxHearts = 5;

  void select(int answer) {
    if (state.phase != LessonPhase.answering) return;
    emit(
      LessonPlayerState(
        selectedAnswer: answer,
        index: state.index,
        correct: state.correct,
        hearts: state.hearts,
        gems: state.gems,
      ),
    );
  }

  void check(LessonPlayerContent lesson) {
    final answer = state.selectedAnswer;
    if (state.phase != LessonPhase.answering || answer == null) return;
    final question = questionAt(lesson, state.index);
    if (answer < 0 || answer >= question.answers.length) return;
    final correct = answer == question.correctIndex;
    final hearts = state.hearts ?? lesson.hearts;
    emit(
      LessonPlayerState(
        selectedAnswer: answer,
        index: state.index,
        correct: state.correct + (correct ? 1 : 0),
        hearts: correct ? hearts : (hearts - 1).clamp(0, maxHearts),
        gems: state.gems ?? lesson.gems,
        wasCorrect: correct,
        phase: LessonPhase.feedback,
      ),
    );
  }

  void continueAfterFeedback(LessonPlayerContent lesson) {
    if (state.phase != LessonPhase.feedback) return;
    final next = state.index + 1;
    final total = 1 + lesson.practiceQuestions.length;
    if (state.hearts == 0) {
      emit(
        LessonPlayerState(
          index: next,
          correct: state.correct,
          hearts: 0,
          gems: state.gems,
          phase: LessonPhase.outOfHearts,
        ),
      );
    } else {
      _advance(next, total, state.hearts!, state.gems!);
    }
  }

  void refillAfterReview(LessonPlayerContent lesson) {
    if (state.phase != LessonPhase.outOfHearts) return;
    _advance(
      state.index,
      1 + lesson.practiceQuestions.length,
      maxHearts,
      state.gems!,
    );
  }

  void purchaseHearts(LessonPlayerContent lesson) {
    final gems = state.gems ?? 0;
    if (state.phase != LessonPhase.outOfHearts || gems < refillCost) return;
    _advance(
      state.index,
      1 + lesson.practiceQuestions.length,
      maxHearts,
      gems - refillCost,
    );
  }

  void _advance(int index, int total, int hearts, int gems) {
    final complete = index >= total;
    emit(
      LessonPlayerState(
        index: index,
        correct: state.correct,
        hearts: hearts,
        gems: gems,
        phase: complete ? LessonPhase.complete : LessonPhase.answering,
        result: complete
            ? UnitPracticeResult(correct: state.correct, total: total)
            : null,
      ),
    );
  }

  static UnitPracticeQuestion questionAt(LessonPlayerContent data, int index) =>
      index == 0
      ? UnitPracticeQuestion(
          prompt: data.question,
          answers: data.answers,
          correctIndex: data.correctIndex,
          explanation: data.explanation,
        )
      : data.practiceQuestions[index - 1];
}
