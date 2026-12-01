import '../../../../shared/domain/entities/course_language.dart';
import '../../../../shared/data/datasources/sample_learning_preview_source.dart';
import '../../domain/entities/story_content.dart';
import '../../../../shared/domain/entities/learning_answer.dart';

class FakeStoryDatasource extends SampleLearningPreviewSource<StoryContent> {
  const FakeStoryDatasource()
    : super(
        const StoryContent(
          setting: 'Ở quán cà phê',
          question: 'A thích ăn gì?',
          dialogue: [
            DialogueLine(
              language: CourseLanguage.korean,
              speaker: 'A',
              original: '사과를 좋아해요?',
              romanization: 'Sagwareul joahaeyo?',
              translation: 'Bạn thích ăn táo không?',
            ),
            DialogueLine(
              language: CourseLanguage.korean,
              speaker: 'B',
              original: '좋아해요.',
              romanization: 'Joahaeyo.',
              translation: 'Tôi thích.',
            ),
            DialogueLine(
              language: CourseLanguage.korean,
              speaker: 'A',
              original: '저는 사과를 좋아해요.',
              romanization: 'Jeoneun sagwareul joahaeyo.',
              translation: 'Tôi thích ăn táo.',
            ),
            DialogueLine(
              language: CourseLanguage.korean,
              speaker: 'B',
              original: '사과?',
              romanization: 'Sagwa?',
              translation: 'Táo à?',
            ),
          ],
          answers: [
            LearningAnswer(
              label: 'Quả táo',
              illustration: AnswerIllustration.apple,
            ),
            LearningAnswer(
              label: 'Quả cam',
              illustration: AnswerIllustration.orange,
            ),
          ],
        ),
      );
}
