import 'package:dartz/dartz.dart';

import '../../../core/error/failures.dart';
import '../../../core/usecase/usecase.dart';

abstract interface class LearningPreviewSource {
  Future<Either<Failure, Unit>> prepare();
}

class LoadLearningPreview implements UseCase<Unit, NoParams> {
  const LoadLearningPreview(this._source);

  final LearningPreviewSource _source;

  @override
  Future<Either<Failure, Unit>> call(NoParams params) =>
      _source.prepare().timeout(
        const Duration(seconds: 10),
        onTimeout: () => const Left(UnexpectedFailure()),
      );
}
