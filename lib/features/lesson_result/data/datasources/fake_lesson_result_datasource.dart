import '../../../../shared/data/datasources/sample_learning_preview_source.dart';
import '../../domain/entities/lesson_result_content.dart';

class FakeLessonResultDatasource
    extends SampleLearningPreviewSource<LessonResultContent> {
  const FakeLessonResultDatasource()
    : super(
        const LessonResultContent(
          xp: 10,
          perfectXp: 15,
          correct: 9,
          total: 10,
          streakDays: 3,
          unit: 1,
          completed: 2,
          unitTotal: 8,
        ),
      );
}
