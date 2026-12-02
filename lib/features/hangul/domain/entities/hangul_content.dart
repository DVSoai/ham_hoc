final class HangulContent {
  const HangulContent({
    required this.consonants,
    required this.overviewNote,
    required this.vowels,
    required this.doubleConsonants,
    required this.compoundVowels,
    required this.syllableNote,
    required this.initialIeungNote,
    required this.batchimNote,
    required this.examples,
  });

  final List<HangulConsonant> consonants;
  final String overviewNote;
  final List<HangulVowel> vowels;
  final List<HangulConsonant> doubleConsonants;
  final List<HangulVowel> compoundVowels;
  final String syllableNote;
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
  const HangulVowel({
    required this.letter,
    required this.romanization,
    required this.example,
  });

  final String letter;
  final String romanization;
  final String example;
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
