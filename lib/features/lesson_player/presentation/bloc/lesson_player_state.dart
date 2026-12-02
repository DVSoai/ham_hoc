import '../../domain/entities/lesson_player_content.dart';

enum LessonPhase { answering, feedback, outOfHearts, complete }

final class LessonPlayerState {
  const LessonPlayerState({
    this.selectedAnswer,
    this.index = 0,
    this.correct = 0,
    required this.hearts,
    required this.gems,
    this.wasCorrect = false,
    this.phase = LessonPhase.answering,
    this.result,
  });

  final int? selectedAnswer;
  final int index;
  final int correct;
  final int hearts;
  final int gems;
  final bool wasCorrect;
  final LessonPhase phase;
  final UnitPracticeResult? result;
}
