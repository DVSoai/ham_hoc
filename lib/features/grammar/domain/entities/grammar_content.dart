import '../../../../shared/domain/entities/course_language.dart';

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
  const GrammarPart({
    required this.label,
    required this.example,
    required this.korean,
    required this.role,
  });

  final String label;
  final String example;
  final String korean;
  final String role;
}

final class GrammarExample {
  const GrammarExample({
    required this.language,
    required this.sentence,
    required this.translation,
    required this.romanization,
    required this.illustration,
  });

  final CourseLanguage language;
  final String sentence;
  final String translation;
  final String romanization;
  final String illustration;
}
