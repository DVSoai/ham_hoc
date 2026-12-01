enum HangulTab {
  consonants(label: 'Phụ âm (14)'),
  vowels(label: 'Nguyên âm (10)'),
  syllables(label: 'Ghép âm tiết');

  const HangulTab({required this.label});

  final String label;
}
