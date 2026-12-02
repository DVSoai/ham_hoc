import '../../../../shared/data/datasources/fake_study_word_catalog.dart';
import '../../../../shared/domain/entities/study_word.dart';
import '../../domain/entities/wordbook_entry.dart';
import 'wordbook_datasource.dart';

class FakeWordbookDatasource implements WordbookDatasource {
  const FakeWordbookDatasource();

  static final _entries = [
    _entry(sampleApple, 1, 'apple'),
    _entry(sampleRice, 1, 'rice'),
    _entry(sampleLike, 1, 'heart'),
    _entry(samplePear, 2),
    _entry(sampleBoat, 2),
  ];

  static WordbookEntry _entry(
    StudyWord word,
    int unit, [
    String? illustration,
  ]) => WordbookEntry(
    id: word.id,
    language: word.course,
    word: word.word,
    romanization: word.reading,
    meaning: word.meaning,
    unit: unit,
    illustration: illustration,
  );

  @override
  Future<List<WordbookEntry>> fetchPage({
    required int page,
    required int pageSize,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 300));
    return _entries.skip((page - 1) * pageSize).take(pageSize).toList();
  }
}
