import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../shared/domain/entities/course.dart';
import '../../../../shared/domain/entities/study_word.dart';
import '../../domain/entities/study_deck.dart';
import '../../domain/repositories/deck_library_repository.dart';
import 'deck_library_state.dart';

class DeckLibraryCubit extends Cubit<DeckLibraryState> {
  DeckLibraryCubit(this._repository, this._course)
    : super(DeckLibraryState(_repository.read(_course)));

  final DeckLibraryRepository _repository;
  final Course _course;

  List<StudyWord> get catalog => _repository.catalog(_course);
  List<StudyWord> get savedWords => _repository.savedWords(_course);
  List<StudyWord> get notedWords => _repository.notedWords(_course);
  List<StudyWord> wordsFor(StudyDeck deck) =>
      _repository.resolveWords(_course, deck.wordIds);

  void toggleSaved(String id) {
    final library = state.library;
    final saved = {...library.saved};
    if (!saved.add(id)) saved.remove(id);
    _update(
      DeckLibrary(
        saved: Set.unmodifiable(saved),
        notes: library.notes,
        decks: library.decks,
      ),
    );
  }

  void saveNote(String id, String text) {
    final library = state.library;
    final notes = {...library.notes};
    final note = text.trim();
    if (note.isEmpty) {
      notes.remove(id);
    } else {
      notes[id] = note;
    }
    _update(
      DeckLibrary(
        saved: library.saved,
        notes: Map.unmodifiable(notes),
        decks: library.decks,
      ),
    );
  }

  void toggleSelection(String id) {
    final selected = {...state.selected};
    if (!selected.add(id)) selected.remove(id);
    emit(DeckLibraryState(state.library, selected: Set.unmodifiable(selected)));
  }

  void clearSelection() => emit(DeckLibraryState(state.library));

  bool createDeck(String name, List<StudyWord> source) {
    final label = name.trim();
    final wordIds = source
        .map((word) => word.id)
        .where(state.selected.contains)
        .toList();
    if (label.isEmpty || wordIds.isEmpty) return false;
    final library = state.library;
    _update(
      DeckLibrary(
        saved: library.saved,
        notes: library.notes,
        decks: List.unmodifiable([
          ...library.decks,
          StudyDeck(name: label, wordIds: List.unmodifiable(wordIds)),
        ]),
      ),
    );
    clearSelection();
    return true;
  }

  void _update(DeckLibrary library) {
    _repository.write(_course, library);
    emit(DeckLibraryState(library, selected: state.selected));
  }
}
