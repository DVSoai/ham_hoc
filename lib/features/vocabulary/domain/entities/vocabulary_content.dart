import '../../../../shared/domain/entities/course_language.dart';

final class VocabularyContent {
  const VocabularyContent({
    required this.language,
    required this.position,
    required this.total,
    required this.word,
    required this.romanization,
    required this.meaning,
    required this.illustration,
    required this.sentence,
    required this.translation,
    required this.sentenceRomanization,
  });

  final CourseLanguage language;
  final int position;
  final int total;
  final String word;
  final String romanization;
  final String meaning;
  final String illustration;
  final String sentence;
  final String translation;
  final String sentenceRomanization;
}
