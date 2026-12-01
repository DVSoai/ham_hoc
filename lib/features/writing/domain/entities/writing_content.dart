final class WritingContent {
  const WritingContent({
    required this.character,
    required this.pinyin,
    required this.meaning,
    required this.strokes,
  });

  final String character;
  final String pinyin;
  final String meaning;
  final List<WritingStroke> strokes;
}

final class WritingStroke {
  const WritingStroke({required this.description, required this.svgPath});

  final String description;
  final String svgPath;
}
