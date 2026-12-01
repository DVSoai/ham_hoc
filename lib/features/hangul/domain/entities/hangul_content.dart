final class HangulContent {
  const HangulContent({
    required this.consonants,
    required this.overviewNote,
    required this.vowels,
    required this.initialIeungNote,
    required this.batchimNote,
    required this.examples,
  });

  final List<HangulConsonant> consonants;
  final String overviewNote;
  final List<HangulVowel> vowels;
  final String initialIeungNote;
  final String batchimNote;
  final List<HangulSyllable> examples;
}

final class HangulConsonant {
  const HangulConsonant({
    required this.letter,
    required this.sound,
    required this.example,
    required this.romanization,
  });

  final String letter;
  final String sound;
  final String example;
  final String romanization;
}

final class HangulVowel {
  const HangulVowel({required this.letter, required this.romanization});

  final String letter;
  final String romanization;
}

final class HangulSyllable {
  const HangulSyllable({
    required this.expression,
    required this.audio,
    required this.note,
  });

  final String expression;
  final String audio;
  final String note;
}
