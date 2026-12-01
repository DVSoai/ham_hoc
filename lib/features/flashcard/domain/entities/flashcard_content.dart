import '../../../../shared/domain/entities/course_language.dart';

final class FlashcardContent {
  const FlashcardContent({
    required this.language,
    required this.word,
    required this.illustration,
    required this.romanization,
    required this.meaning,
    required this.reviewed,
    required this.total,
  });

  final CourseLanguage language;
  final String word;
  final String illustration;
  final String romanization;
  final String meaning;
  final int reviewed;
  final int total;
}
