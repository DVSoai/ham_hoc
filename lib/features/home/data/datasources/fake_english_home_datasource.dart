import '../../../../shared/data/datasources/sample_learning_preview_source.dart';
import '../../domain/entities/home_content.dart';

class FakeEnglishHomeDatasource
    extends SampleLearningPreviewSource<HomeContent> {
  const FakeEnglishHomeDatasource()
    : super(
        const HomeContent(
          greeting: 'Chào mừng, Bạn học!',
          unit: 1,
          unitName: 'Hello',
          unitTotal: 5,
          hearts: 5,
          gems: 120,
          todayXp: 10,
          regional: RegionalHomeContent(
            level: 'L0 — Nền tảng',
            currentLesson: 1,
            reviewDue: 12,
            topics: ['Ẩm thực', 'Du lịch', 'Mua sắm'],
          ),
          path: [
            LearningPathEntry(
              title: "Hello!",
              status: LessonStatus.available,
              description: "Chào hỏi",
            ),
            LearningPathEntry(
              title: "What's your name?",
              status: LessonStatus.locked,
              description: "Hỏi tên",
            ),
            LearningPathEntry(
              title: "Who is he?",
              status: LessonStatus.locked,
              description: "Giới thiệu người khác",
            ),
            LearningPathEntry(
              title: "I am a student.",
              status: LessonStatus.locked,
              description: "Giới thiệu bản thân",
            ),
            LearningPathEntry(
              title: "I like English.",
              status: LessonStatus.locked,
              description: "Nói về sở thích",
            ),
          ],
        ),
      );
}
