import '../../../../shared/data/datasources/sample_learning_preview_source.dart';
import '../../../../shared/domain/repositories/learning_preferences_repository.dart';
import '../../../lesson_engine/domain/lesson.dart';
import '../../domain/entities/learning_path_content.dart';

class FakeLearningPathDatasource
    implements LearningPreviewSource<LearningPathContent> {
  const FakeLearningPathDatasource(this._lessons, this._preferences);

  final LessonRepository _lessons;
  final LearningPreferencesRepository _preferences;

  @override
  Future<LearningPathContent> fetch() async {
    final active = (await _preferences.read()).courseSelection.activeCourse;
    final first = await _lessons.unit(
      LessonAddress(active.course, level: active.enrollment.startingLevel.name),
    );
    return LearningPathContent(
      units: [
        if (first != null)
          LearningUnit(
            number: 1,
            title: first.title,
            lessons: first.lessons.length,
            active: true,
          ),
        const LearningUnit(number: 2, title: 'Gia đình', lessons: 5),
        const LearningUnit(number: 3, title: 'Cuộc sống hàng ngày', lessons: 5),
        const LearningUnit(number: 4, title: 'Ăn uống', lessons: 5),
      ],
    );
  }
}
