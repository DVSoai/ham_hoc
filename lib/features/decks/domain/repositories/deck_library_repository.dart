import '../../../../shared/domain/entities/course.dart';
import '../entities/study_deck.dart';

abstract interface class DeckLibraryRepository {
  DeckLibrary read(Course course);
  void write(Course course, DeckLibrary library);
}
