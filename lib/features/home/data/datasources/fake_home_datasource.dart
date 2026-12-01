import '../../../../shared/data/datasources/sample_learning_preview_source.dart';
import '../../domain/entities/home_content.dart';

class FakeHomeDatasource extends SampleLearningPreviewSource<HomeContent> {
  const FakeHomeDatasource()
    : super(
        const HomeContent(
          greeting: 'Chào mừng, Bạn học!',

          unit: 1,
          unitName: 'Làm quen',

          unitTotal: 5,

          hearts: 5,

          gems: 0,
          todayXp: 10,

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
