final class FlashcardContent {
  const FlashcardContent({
    required this.word,
    required this.romanization,
    required this.meaning,
    required this.reviewed,
    required this.total,
  });

  final String word;
  final String romanization;
  final String meaning;
  final int reviewed;
  final int total;
}
