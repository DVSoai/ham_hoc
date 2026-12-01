import '../../../../shared/data/datasources/sample_learning_preview_source.dart';
import '../../domain/entities/home_content.dart';

class FakeHomeDatasource extends SampleLearningPreviewSource<HomeContent> {
  const FakeHomeDatasource()
    : super(
        const HomeContent(
          language: 'Tiếng Hàn',
          greeting: 'Chào mừng, Bạn học!',
          level: 'L0 — Nền tảng',
          unit: 1,
          unitName: 'Làm quen',
          unitCompleted: 1,
          unitTotal: 5,
          streakDays: 3,
          hearts: 5,
          xp: 120,
          gems: 0,
          todayXp: 10,
          goalXp: 20,
          path: [
            LearningPathEntry(
              title: 'Xin chào!',
              status: LessonStatus.completed,
              destination: LearningPathDestination.alphabet,
            ),
            LearningPathEntry(
              title: 'Giới thiệu bản thân',
              status: LessonStatus.current,
              destination: LearningPathDestination.vocabulary,
            ),
            LearningPathEntry(
              title: 'Bạn đến từ đâu?',
              status: LessonStatus.available,
              destination: LearningPathDestination.grammar,
            ),
            LearningPathEntry(
              title: 'Bài luyện tập Unit 1',
              status: LessonStatus.locked,
            ),
            LearningPathEntry(
              title: 'Tổng kết Unit 1',
              status: LessonStatus.locked,
            ),
            LearningPathEntry(
              title: 'Luyện tập',
              status: LessonStatus.available,
              destination: LearningPathDestination.practice,
            ),
            LearningPathEntry(
              title: 'Hội thoại',
              status: LessonStatus.available,
              destination: LearningPathDestination.story,
            ),
            LearningPathEntry(
              title: 'Ôn tập',
              status: LessonStatus.available,
              destination: LearningPathDestination.review,
            ),
          ],
        ),
      );
}
