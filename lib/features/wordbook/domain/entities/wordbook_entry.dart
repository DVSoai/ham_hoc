import '../../../../shared/domain/entities/course.dart';
import '../../../../shared/domain/entities/study_word.dart';

class WordbookEntry {
  const WordbookEntry({
    required this.language,
    required this.id,
    required this.word,
    required this.romanization,
    required this.meaning,
    required this.unit,
    this.illustration,
  });

  final Course language;
  final String id;
  final String word;
  final String romanization;
  final String meaning;
  final int unit;
  final String? illustration;

  StudyWord toStudyWord() => StudyWord(
    id: id,
    word: word,
    meaning: meaning,
    reading: romanization,
    course: language,
  );
}
