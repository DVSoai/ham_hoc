import '../../../../shared/domain/entities/course_language.dart';
import '../../../../shared/data/datasources/sample_learning_preview_source.dart';
import '../../domain/entities/lesson_player_content.dart';
import '../../../../shared/domain/entities/learning_answer.dart';

class FakeLessonPlayerDatasource
    extends SampleLearningPreviewSource<LessonPlayerContent> {
  const FakeLessonPlayerDatasource()
    : super(
        const LessonPlayerContent(
          language: CourseLanguage.korean,
          number: 4,
          total: 10,
          hearts: 5,
          question: '사과 có nghĩa là gì?',
          word: '사과',
          illustration: 'apple',
          answers: [
            LearningAnswer(
              label: 'Quả táo',
              illustration: AnswerIllustration.apple,
            ),
            LearningAnswer(
              label: 'Quả cam',
              illustration: AnswerIllustration.orange,
            ),
            LearningAnswer(label: 'Cơm', illustration: AnswerIllustration.rice),
            LearningAnswer(
              label: 'Sách',
              illustration: AnswerIllustration.book,
            ),
          ],
        ),
      );
}
