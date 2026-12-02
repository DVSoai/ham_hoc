import '../../domain/entities/study_deck.dart';

final class DeckLibraryState {
  const DeckLibraryState(this.library, {this.selected = const {}});
  final DeckLibrary library;
  final Set<String> selected;
}
