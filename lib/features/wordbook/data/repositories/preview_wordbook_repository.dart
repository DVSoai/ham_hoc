import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../../domain/entities/wordbook_entry.dart';
import '../../domain/repositories/wordbook_repository.dart';

class PreviewWordbookRepository implements WordbookRepository {
  const PreviewWordbookRepository();

  static const _entries = [
    WordbookEntry(
      word: '사과',
      romanization: 'sa-gwa',
      meaning: 'Quả táo',
      unit: 1,
    ),
    WordbookEntry(word: '밥', romanization: 'bap', meaning: 'Cơm', unit: 1),
    WordbookEntry(
      word: '좋아해요',
      romanization: 'joahaeyo',
      meaning: 'Thích',
      unit: 1,
    ),
  ];

  @override
  Future<Either<Failure, List<WordbookEntry>>> fetchPage({
    required int page,
    required int pageSize,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 300));
    return Right(_entries.skip((page - 1) * pageSize).take(pageSize).toList());
  }
}
