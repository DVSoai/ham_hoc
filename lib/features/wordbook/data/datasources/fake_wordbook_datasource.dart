import '../../../../shared/domain/entities/course_language.dart';
import '../../domain/entities/wordbook_entry.dart';
import 'wordbook_datasource.dart';

class FakeWordbookDatasource implements WordbookDatasource {
  const FakeWordbookDatasource();

  static const _entries = [
    WordbookEntry(
      language: CourseLanguage.korean,
      word: '사과',
      romanization: 'sa-gwa',
      meaning: 'Quả táo',
      illustration: 'apple',
      unit: 1,
    ),
    WordbookEntry(
      language: CourseLanguage.korean,
      word: '밥',
      romanization: 'bap',
      meaning: 'Cơm',
      illustration: 'rice',
      unit: 1,
    ),
    WordbookEntry(
      language: CourseLanguage.korean,
      word: '좋아해요',
      romanization: 'joahaeyo',
      meaning: 'Thích',
      illustration: 'heart',
      unit: 1,
    ),
  ];

  @override
  Future<List<WordbookEntry>> fetchPage({
    required int page,
    required int pageSize,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 300));
    return _entries.skip((page - 1) * pageSize).take(pageSize).toList();
  }
}
