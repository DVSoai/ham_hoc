import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../entities/wordbook_entry.dart';
import '../repositories/wordbook_repository.dart';

class GetWordbookPage {
  const GetWordbookPage(this.repository);

  final WordbookRepository repository;

  Future<Either<Failure, List<WordbookEntry>>> call(int page, int pageSize) =>
      repository.fetchPage(page: page, pageSize: pageSize);
}
