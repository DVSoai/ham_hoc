import '../../../../shared/domain/entities/course_language.dart';
import '../../../../shared/domain/entities/learning_answer.dart';

final class LessonPlayerContent {
  const LessonPlayerContent({
    required this.language,
    required this.number,
    required this.total,
    required this.hearts,
    required this.question,
    required this.word,
    required this.illustration,
    required this.answers,
  });

  final CourseLanguage language;
  final int number;
  final int total;
  final int hearts;
  final String question;
  final String word;
  final String illustration;
  final List<LearningAnswer> answers;
}
