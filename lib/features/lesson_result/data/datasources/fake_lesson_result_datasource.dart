import '../../../../shared/data/datasources/sample_learning_preview_source.dart';
import '../../domain/entities/lesson_result_content.dart';

class FakeLessonResultDatasource
    extends SampleLearningPreviewSource<LessonResultContent> {
  const FakeLessonResultDatasource()
    : super(
        const LessonResultContent(
          xp: 20,
          streakDays: 1,
          words: 3,
          tasks: [
            'Bạn đã hoàn thành Bài 1',
            'Học từ vựng',
            'Làm bài luyện tập',
            'Ôn lại kiến thức',
          ],
        ),
      );
}
