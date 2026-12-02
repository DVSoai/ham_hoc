import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../../../../shared/domain/entities/course.dart';
import '../../../../shared/domain/repositories/learning_preferences_repository.dart';
import '../../domain/entities/wordbook_entry.dart';
import '../../domain/repositories/wordbook_repository.dart';
import '../datasources/wordbook_datasource.dart';

class PreviewWordbookRepository implements WordbookRepository {
  const PreviewWordbookRepository(this._preferences, this._sources);

  final LearningPreferencesRepository _preferences;
  final Map<Course, WordbookDatasource> _sources;

  @override
  Future<Either<Failure, List<WordbookEntry>>> fetchPage({
    required int page,
    required int pageSize,
  }) async {
    final source =
        _sources[(await _preferences.read())
            .courseSelection
            .activeCourse
            .course];
    if (source == null) return const Left(ContentUnavailableFailure());
    return Right(await source.fetchPage(page: page, pageSize: pageSize));
  }
}
