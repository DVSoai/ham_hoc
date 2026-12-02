import '../../../../shared/domain/entities/course.dart';
import '../../../../shared/domain/entities/study_word.dart';
import '../../../../shared/data/datasources/sample_learning_preview_source.dart';
import '../../domain/entities/lesson_player_content.dart';
import '../../../../shared/domain/entities/learning_answer.dart';

class FakeLessonPlayerDatasource
    extends SampleLearningPreviewSource<LessonPlayerContent> {
  const FakeLessonPlayerDatasource()
    : super(
        const LessonPlayerContent(
          language: Course.korean,
          number: 1,
          total: 10,
          hearts: 5,
          question: '사과 có nghĩa là gì?',
          word: '사과',
          illustration: 'apple',
          explanation: '사과 nghĩa là quả táo.',
          gems: 120,
          reviewWords: [
            StudyWord(
              word: '사과',
              meaning: 'Quả táo',
              reading: 'sa-gwa',
              course: Course.korean,
            ),
            StudyWord(
              word: '밥',
              meaning: 'Cơm',
              reading: 'bap',
              course: Course.korean,
            ),
            StudyWord(
              word: '좋아해요',
              meaning: 'Thích',
              reading: 'joahaeyo',
              course: Course.korean,
            ),
          ],
          practiceQuestions: _practiceQuestions,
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

const _practiceQuestions = [
  UnitPracticeQuestion(
    prompt: '밥 có nghĩa là gì?',
    answers: [
      LearningAnswer(label: 'Quả táo', illustration: AnswerIllustration.book),
      LearningAnswer(label: 'Cơm', illustration: AnswerIllustration.book),
      LearningAnswer(label: 'Sách', illustration: AnswerIllustration.book),
    ],
    correctIndex: 1,
    explanation: '밥 nghĩa là cơm.',
  ),
  UnitPracticeQuestion(
    prompt: '좋아해요 có nghĩa là gì?',
    answers: [
      LearningAnswer(label: 'Thích', illustration: AnswerIllustration.book),
      LearningAnswer(label: 'Cơm', illustration: AnswerIllustration.book),
      LearningAnswer(label: 'Quả cam', illustration: AnswerIllustration.book),
    ],
    correctIndex: 0,
    explanation: '좋아해요 có nghĩa là thích.',
  ),
  UnitPracticeQuestion(
    prompt: 'Chọn phiên âm của 가.',
    answers: [
      LearningAnswer(label: 'na', illustration: AnswerIllustration.book),
      LearningAnswer(label: 'ga', illustration: AnswerIllustration.book),
      LearningAnswer(label: 'ma', illustration: AnswerIllustration.book),
    ],
    correctIndex: 1,
    explanation: '가 đọc là ga.',
  ),
  UnitPracticeQuestion(
    prompt: 'Chọn phiên âm của 나.',
    answers: [
      LearningAnswer(label: 'na', illustration: AnswerIllustration.book),
      LearningAnswer(label: 'da', illustration: AnswerIllustration.book),
      LearningAnswer(label: 'sa', illustration: AnswerIllustration.book),
    ],
    correctIndex: 0,
    explanation: '나 đọc là na.',
  ),
  UnitPracticeQuestion(
    prompt: 'Chọn nguyên âm đọc là a.',
    answers: [
      LearningAnswer(label: 'ㅜ', illustration: AnswerIllustration.book),
      LearningAnswer(label: 'ㅣ', illustration: AnswerIllustration.book),
      LearningAnswer(label: 'ㅏ', illustration: AnswerIllustration.book),
    ],
    correctIndex: 2,
    explanation: 'ㅏ đọc là a.',
  ),
  UnitPracticeQuestion(
    prompt: 'Ghép ㄱ với ㅏ được chữ nào?',
    answers: [
      LearningAnswer(label: '가', illustration: AnswerIllustration.book),
      LearningAnswer(label: '나', illustration: AnswerIllustration.book),
      LearningAnswer(label: '아', illustration: AnswerIllustration.book),
    ],
    correctIndex: 0,
    explanation: 'ㄱ + ㅏ tạo thành 가.',
  ),
  UnitPracticeQuestion(
    prompt: 'Chọn từ chỉ quả táo.',
    answers: [
      LearningAnswer(label: '밥', illustration: AnswerIllustration.book),
      LearningAnswer(label: '사과', illustration: AnswerIllustration.book),
      LearningAnswer(label: '좋아해요', illustration: AnswerIllustration.book),
    ],
    correctIndex: 1,
    explanation: '사과 là quả táo.',
  ),
  UnitPracticeQuestion(
    prompt: '저는 밥을 먹어요. có nghĩa là gì?',
    answers: [
      LearningAnswer(
        label: 'Tôi thích ăn táo.',
        illustration: AnswerIllustration.book,
      ),
      LearningAnswer(
        label: 'Tôi ăn cơm.',
        illustration: AnswerIllustration.book,
      ),
      LearningAnswer(
        label: 'Tôi thích.',
        illustration: AnswerIllustration.book,
      ),
    ],
    correctIndex: 1,
    explanation: '저는 밥을 먹어요. nghĩa là Tôi ăn cơm.',
  ),
  UnitPracticeQuestion(
    prompt: '저는 사과를 좋아해요. có nghĩa là gì?',
    answers: [
      LearningAnswer(
        label: 'Tôi ăn cơm.',
        illustration: AnswerIllustration.book,
      ),
      LearningAnswer(
        label: 'Tôi thích ăn táo.',
        illustration: AnswerIllustration.book,
      ),
      LearningAnswer(
        label: 'Tôi thích.',
        illustration: AnswerIllustration.book,
      ),
    ],
    correctIndex: 1,
    explanation: 'Câu này nghĩa là Tôi thích ăn táo.',
  ),
];
