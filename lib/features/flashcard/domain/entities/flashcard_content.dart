import '../../../../shared/domain/entities/course.dart';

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

  final Course language;
  final String word;
  final String illustration;
  final String romanization;
  final String meaning;
  final int reviewed;
  final int total;
}
