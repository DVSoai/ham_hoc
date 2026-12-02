final class StudyDeck {
  const StudyDeck({required this.name, required this.wordIds});
  final String name;
  final List<String> wordIds;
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
