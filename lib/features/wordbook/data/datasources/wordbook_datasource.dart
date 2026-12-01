import '../../domain/entities/wordbook_entry.dart';

abstract interface class WordbookDatasource {
  Future<List<WordbookEntry>> fetchPage({
    required int page,
    required int pageSize,
  });
}
