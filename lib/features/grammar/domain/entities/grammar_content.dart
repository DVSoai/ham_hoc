final class GrammarContent {
  const GrammarContent({
    required this.topic,
    required this.pattern,
    required this.explanation,
    required this.parts,
    required this.examples,
  });

  final String topic;
  final String pattern;
  final String explanation;
  final List<GrammarPart> parts;
  final List<GrammarExample> examples;
}

final class GrammarPart {
  const GrammarPart({required this.label, required this.example});

  final String label;
  final String example;
}

final class GrammarExample {
  const GrammarExample({required this.sentence, required this.translation});

  final String sentence;
  final String translation;
}
