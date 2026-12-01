import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../../domain/entities/wordbook_entry.dart';
import '../../domain/repositories/wordbook_repository.dart';
import '../datasources/wordbook_datasource.dart';

class PreviewWordbookRepository implements WordbookRepository {
  const PreviewWordbookRepository(this._source);

  final WordbookDatasource _source;

  @override
  Future<Either<Failure, List<WordbookEntry>>> fetchPage({
    required int page,
    required int pageSize,
  }) async => Right(await _source.fetchPage(page: page, pageSize: pageSize));
}
