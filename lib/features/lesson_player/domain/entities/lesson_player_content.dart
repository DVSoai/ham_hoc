import '../../../../shared/domain/entities/course.dart';
import '../../../../shared/domain/entities/study_word.dart';
import '../../../../shared/domain/entities/learning_answer.dart';

final class LessonPlayerContent {
  const LessonPlayerContent({
    required this.language,
    required this.number,
    required this.total,
    required this.unitNumber,
    required this.unitTitle,
    required this.question,
    required this.word,
    required this.illustration,
    required this.answers,
    this.correctIndex = 0,
    this.explanation = '',
    this.practiceQuestions = const [],
    this.reviewWords = const [],
  });

  final Course language;
  final int number;
  final int total;
  final int unitNumber;
  final String unitTitle;
  final String question;
  final String word;
  final String illustration;
  final List<LearningAnswer> answers;
  final int correctIndex;
  final String explanation;
  final List<UnitPracticeQuestion> practiceQuestions;
  final List<StudyWord> reviewWords;
}

final class UnitPracticeQuestion {
  const UnitPracticeQuestion({
    required this.prompt,
    required this.answers,
    required this.correctIndex,
    required this.explanation,
  });

  final String prompt;
  final List<LearningAnswer> answers;
  final int correctIndex;
  final String explanation;
}

final class UnitPracticeResult {
  const UnitPracticeResult({
    required this.correct,
    required this.total,
    required this.course,
    required this.unitNumber,
    required this.unitTitle,
  });

  final Course course;
  final int unitNumber;
  final String unitTitle;

  final int correct;
  final int total;

  int get percent => (100 * correct / total).round();
  int get xp => 50;
}
