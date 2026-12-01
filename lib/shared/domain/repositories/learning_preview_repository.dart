import 'package:dartz/dartz.dart';

import '../../../core/error/failures.dart';

abstract interface class LearningPreviewRepository<T> {
  Future<Either<Failure, T>> fetch();
}
