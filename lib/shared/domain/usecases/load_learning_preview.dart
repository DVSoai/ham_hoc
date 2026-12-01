import 'package:dartz/dartz.dart';

import '../../../core/error/failures.dart';
import '../../../core/usecase/usecase.dart';
import '../repositories/learning_preview_repository.dart';

class LoadLearningPreview<T> implements UseCase<T, NoParams> {
  const LoadLearningPreview(this._repository);

  final LearningPreviewRepository<T> _repository;

  @override
  Future<Either<Failure, T>> call(NoParams params) =>
      _repository.fetch().timeout(
        const Duration(seconds: 10),
        onTimeout: () => const Left(UnexpectedFailure()),
      );
}
