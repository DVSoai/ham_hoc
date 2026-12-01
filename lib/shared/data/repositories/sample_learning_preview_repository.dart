import 'package:dartz/dartz.dart';

import '../../../core/error/failures.dart';
import '../../domain/repositories/learning_preview_repository.dart';
import '../datasources/sample_learning_preview_source.dart';

class SampleLearningPreviewRepository<T>
    implements LearningPreviewRepository<T> {
  const SampleLearningPreviewRepository(this._source);

  final LearningPreviewSource<T> _source;

  @override
  Future<Either<Failure, T>> fetch() async => Right(await _source.fetch());
}
