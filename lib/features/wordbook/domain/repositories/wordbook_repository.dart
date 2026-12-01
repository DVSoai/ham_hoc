import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../entities/wordbook_entry.dart';

abstract interface class WordbookRepository {
  Future<Either<Failure, List<WordbookEntry>>> fetchPage({
    required int page,
    required int pageSize,
  });
}
