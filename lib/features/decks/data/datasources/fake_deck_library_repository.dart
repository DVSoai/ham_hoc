import 'package:injectable/injectable.dart';

import '../../../../shared/domain/entities/course.dart';
import '../../../../shared/domain/entities/study_word.dart';
import '../../../../shared/data/datasources/fake_study_word_catalog.dart';
import '../../domain/entities/study_deck.dart';
import '../../domain/repositories/deck_library_repository.dart';

@LazySingleton(as: DeckLibraryRepository)
class FakeDeckLibraryRepository implements DeckLibraryRepository {
  final _libraries = <Course, DeckLibrary>{};

  @override
  DeckLibrary read(Course course) =>
      _libraries[course] ??
      switch (course) {
        Course.korean => DeckLibrary(
          saved: {sampleApple.id},
          notes: {sampleRice.id: 'Từ đã gặp trong câu ví dụ về bữa ăn.'},
        ),
        _ => const DeckLibrary(),
      };

  @override
  List<StudyWord> catalog(Course course) =>
      course == Course.korean ? sampleKoreanWords : const [];

  @override
  List<StudyWord> savedWords(Course course) =>
      resolveWords(course, read(course).saved);

  @override
  List<StudyWord> notedWords(Course course) =>
      resolveWords(course, read(course).notes.keys);

  @override
  List<StudyWord> resolveWords(Course course, Iterable<String> ids) {
    final byId = {for (final word in catalog(course)) word.id: word};
    return [for (final id in ids) ?byId[id]];
  }

  @override
  void write(Course course, DeckLibrary library) =>
      _libraries[course] = library;
}
