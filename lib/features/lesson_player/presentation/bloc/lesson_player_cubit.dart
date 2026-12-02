import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../shared/domain/repositories/learning_resources_repository.dart';
import '../../domain/entities/lesson_player_content.dart';
import 'lesson_player_state.dart';

class LessonPlayerCubit extends Cubit<LessonPlayerState> {
  LessonPlayerCubit(this._resources)
    : super(
        LessonPlayerState(
          hearts: _resources.hearts,
          gems: _resources.gems,
          phase: _resources.hearts == 0
              ? LessonPhase.outOfHearts
              : LessonPhase.answering,
        ),
      );

  final LearningResourcesRepository _resources;

  static const refillCost = 50;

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
    if (!correct) _resources.loseHeart();
    emit(
      LessonPlayerState(
        selectedAnswer: answer,
        index: state.index,
        correct: state.correct + (correct ? 1 : 0),
        hearts: _resources.hearts,
        gems: _resources.gems,
        wasCorrect: correct,
        phase: LessonPhase.feedback,
      ),
    );
  }

  void continueAfterFeedback(LessonPlayerContent lesson) {
    if (state.phase != LessonPhase.feedback) return;
    final next = state.index + 1;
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
      _advance(next, lesson);
    }
  }

  void refillAfterReview(LessonPlayerContent lesson) {
    if (state.phase != LessonPhase.outOfHearts) return;
    _resources.refillHearts();
    _advance(state.index, lesson);
  }

  bool purchaseHearts(LessonPlayerContent lesson) {
    if (state.phase != LessonPhase.outOfHearts ||
        !_resources.purchaseHearts(refillCost)) {
      return false;
    }
    _advance(state.index, lesson);
    return true;
  }

  void _advance(int index, LessonPlayerContent lesson) {
    final total = 1 + lesson.practiceQuestions.length;
    final complete = index >= total;
    emit(
      LessonPlayerState(
        index: index,
        correct: state.correct,
        hearts: _resources.hearts,
        gems: _resources.gems,
        phase: complete ? LessonPhase.complete : LessonPhase.answering,
        result: complete
            ? UnitPracticeResult(
                correct: state.correct,
                total: total,
                course: lesson.language,
                unitNumber: lesson.unitNumber,
                unitTitle: lesson.unitTitle,
              )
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
