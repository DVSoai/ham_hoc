import 'package:dartz/dartz.dart';

import '../../../core/error/failures.dart';
import '../../domain/entities/course.dart';
import '../../domain/repositories/learning_preferences_repository.dart';
import '../../domain/repositories/learning_preview_repository.dart';
import '../datasources/sample_learning_preview_source.dart';

final class CourseLearningPreviewRepository<T>
    implements LearningPreviewRepository<T> {
  const CourseLearningPreviewRepository(this._preferences, this._sources);

  final LearningPreferencesRepository _preferences;
  final Map<Course, LearningPreviewSource<T>> _sources;

  @override
  Future<Either<Failure, T>> fetch() async {
    final source =
        _sources[(await _preferences.read())
            .courseSelection
            .activeCourse
            .course];
    if (source == null) return const Left(ContentUnavailableFailure());
    return Right(await source.fetch());
  }
}
