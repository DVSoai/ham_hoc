import '../../../../shared/data/datasources/sample_learning_preview_source.dart';
import '../../domain/entities/home_content.dart';

class FakeHomeDatasource extends SampleLearningPreviewSource<HomeContent> {
  const FakeHomeDatasource()
    : super(
        const HomeContent(
          greeting: 'Chào mừng, Bạn học!',

          unit: 1,
          unitName: 'Làm quen',

          gems: 0,
          todayXp: 10,
          level: 'L0 — Nền tảng',
          currentLesson: 2,
          reviewDue: 12,
          topics: ['Ẩm thực', 'Du lịch', 'Mua sắm'],
          reviewDestination: LearningPathDestination.review,
          shortcuts: [
            HomeShortcut('Lộ trình học', LearningPathDestination.learningPath),
            HomeShortcut('Luyện tập', LearningPathDestination.practice),
            HomeShortcut('Hội thoại', LearningPathDestination.story),
            HomeShortcut('Bảng Hangul', LearningPathDestination.alphabet),
          ],

          lessons: [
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
          ],
        ),
      );
}
