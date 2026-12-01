final class FlashcardContent {
  const FlashcardContent({
    required this.word,
    required this.illustration,
    required this.romanization,
    required this.meaning,
    required this.reviewed,
    required this.total,
  });

  final String word;
  final String illustration;
  final String romanization;
  final String meaning;
  final int reviewed;
  final int total;
}
