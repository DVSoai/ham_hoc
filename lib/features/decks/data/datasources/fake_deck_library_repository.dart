import 'package:injectable/injectable.dart';

import '../../../../shared/domain/entities/course.dart';
import '../../domain/entities/study_deck.dart';
import '../../domain/repositories/deck_library_repository.dart';

@LazySingleton(as: DeckLibraryRepository)
class FakeDeckLibraryRepository implements DeckLibraryRepository {
  final _libraries = <Course, DeckLibrary>{};

  @override
  DeckLibrary read(Course course) =>
      _libraries[course] ??
      switch (course) {
        Course.korean => const DeckLibrary(
          saved: {'사과'},
          notes: {'밥': 'Từ đã gặp trong câu ví dụ về bữa ăn.'},
        ),
        _ => const DeckLibrary(),
      };

  @override
  void write(Course course, DeckLibrary library) =>
      _libraries[course] = library;
}
