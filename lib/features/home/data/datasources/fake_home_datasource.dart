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
              destination: LearningPathDestination.alphabet,
            ),
            LearningPathEntry(
              title: 'Giới thiệu bản thân',
              destination: LearningPathDestination.vocabulary,
            ),
            LearningPathEntry(
              title: 'Bạn đến từ đâu?',
              destination: LearningPathDestination.grammar,
            ),
            LearningPathEntry(
              title: 'Luyện tập',
              destination: LearningPathDestination.practice,
            ),
            LearningPathEntry(
              title: 'Hội thoại',
              destination: LearningPathDestination.story,
            ),
            LearningPathEntry(
              title: 'Ôn tập',
              destination: LearningPathDestination.review,
            ),
            LearningPathEntry(title: 'Luyện tập'),
            LearningPathEntry(title: 'Tổng kết Unit 1'),
          ],
        ),
      );
}
