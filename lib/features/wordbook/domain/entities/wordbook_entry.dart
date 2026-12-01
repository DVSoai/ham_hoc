import '../../../../shared/domain/entities/course_language.dart';

class WordbookEntry {
  const WordbookEntry({
    required this.language,
    required this.word,
    required this.romanization,
    required this.meaning,
    required this.unit,
    this.illustration,
  });

  final CourseLanguage language;
  final String word;
  final String romanization;
  final String meaning;
  final int unit;
  final String? illustration;
}
