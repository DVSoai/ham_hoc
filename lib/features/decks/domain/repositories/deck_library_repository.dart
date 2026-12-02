import '../../../../shared/domain/entities/study_word.dart';
import '../../../../shared/domain/entities/course.dart';
import '../entities/study_deck.dart';

abstract interface class DeckLibraryRepository {
  DeckLibrary read(Course course);
  List<StudyWord> catalog(Course course);
  List<StudyWord> savedWords(Course course);
  List<StudyWord> notedWords(Course course);
  List<StudyWord> resolveWords(Course course, Iterable<String> ids);
  void write(Course course, DeckLibrary library);
}
