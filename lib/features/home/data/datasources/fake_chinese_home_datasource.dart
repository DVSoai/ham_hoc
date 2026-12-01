import '../../../../shared/data/datasources/sample_learning_preview_source.dart';
import '../../domain/entities/home_content.dart';

class FakeChineseHomeDatasource
    extends SampleLearningPreviewSource<HomeContent> {
  const FakeChineseHomeDatasource()
    : super(
        const HomeContent(
          greeting: 'Chào mừng, Bạn học!',
          unit: 1,
          unitName: 'Xin chào',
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
              title: "你好!",
              status: LessonStatus.available,
              romanization: "nǐ hǎo!",
              description: "Chào hỏi và làm quen",
            ),
            LearningPathEntry(
              title: "你叫什么名字?",
              status: LessonStatus.locked,
              romanization: "nǐ jiào shénme míngzi?",
              description: "Hỏi và nói tên",
            ),
            LearningPathEntry(
              title: "他是谁?",
              status: LessonStatus.locked,
              romanization: "tā shì shuí?",
              description: "Giới thiệu người khác",
            ),
            LearningPathEntry(
              title: "我是学生。",
              status: LessonStatus.locked,
              romanization: "wǒ shì xuéshēng.",
              description: "Giới thiệu bản thân",
            ),
            LearningPathEntry(
              title: "我喜欢中文。",
              status: LessonStatus.locked,
              romanization: "wǒ xǐhuān Zhōngwén.",
              description: "Nói về sở thích",
            ),
          ],
        ),
      );
}
