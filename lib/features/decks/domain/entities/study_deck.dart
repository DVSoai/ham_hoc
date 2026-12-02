import '../../../../shared/domain/entities/study_word.dart';

final class StudyDeck {
  const StudyDeck({required this.name, required this.words});
  final String name;
  final List<StudyWord> words;
}

final class DeckLibrary {
  const DeckLibrary({
    this.saved = const {},
    this.notes = const {},
    this.decks = const [],
  });
  final Set<String> saved;
  final Map<String, String> notes;
  final List<StudyDeck> decks;
}
