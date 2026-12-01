import '../../../../shared/data/datasources/sample_learning_preview_source.dart';
import '../../domain/entities/home_content.dart';

class FakeHomeDatasource extends SampleLearningPreviewSource<HomeContent> {
  const FakeHomeDatasource()
    : super(
        const HomeContent(
          language: 'Tiếng Hàn',
          greeting: 'Tiếp tục học tiếng Hàn!',
          level: 'L0 — Nền tảng',
          unit: 1,
          unitName: 'Hangul',
          unitCompleted: 2,
          unitTotal: 8,
          streakDays: 3,
          hearts: 5,
          xp: 120,
          gems: 0,
          todayXp: 10,
          goalXp: 20,
          path: [
            LearningPathEntry(
              title: 'Bảng Hangul',
              destination: LearningPathDestination.alphabet,
            ),
            LearningPathEntry(
              title: 'Học từ mới',
              destination: LearningPathDestination.vocabulary,
            ),
            LearningPathEntry(
              title: 'Ngữ pháp',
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
