import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../core/error/failures.dart';
import '../../domain/usecases/load_learning_preview.dart';

@LazySingleton(as: LearningPreviewSource)
class LocalLearningPreviewSource implements LearningPreviewSource {
  @override
  Future<Either<Failure, Unit>> prepare() async {
    // The approved content is local. Exercise the loading UI without a server.
    await Future<void>.delayed(const Duration(milliseconds: 300));
    return const Right(unit);
  }
}
