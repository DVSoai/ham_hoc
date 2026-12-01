class WordbookEntry {
  const WordbookEntry({
    required this.word,
    required this.romanization,
    required this.meaning,
    required this.unit,
    this.illustration,
  });

  final String word;
  final String romanization;
  final String meaning;
  final int unit;
  final String? illustration;
}
