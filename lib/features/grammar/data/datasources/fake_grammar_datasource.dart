import '../../../../shared/domain/entities/course_language.dart';
import '../../../../shared/data/datasources/sample_learning_preview_source.dart';
import '../../domain/entities/grammar_content.dart';

class FakeGrammarDatasource
    extends SampleLearningPreviewSource<GrammarContent> {
  const FakeGrammarDatasource()
    : super(
        const GrammarContent(
          topic: 'Cấu trúc SOV',
          pattern: 'Chủ ngữ → Tân ngữ → Động từ',
          explanation:
              'Trong câu tiếng Hàn, tân ngữ đứng trước động từ. Động từ đứng cuối câu.',
          parts: [
            GrammarPart(
              label: 'Chủ ngữ',
              example: 'Tôi',
              korean: '저는',
              role: 'Người / đối tượng',
            ),
            GrammarPart(
              label: 'Tân ngữ',
              example: 'táo',
              korean: '사과를',
              role: 'Đối tượng bị tác động',
            ),
            GrammarPart(
              label: 'Động từ',
              example: 'thích ăn',
              korean: '좋아해요.',
              role: 'Hành động',
            ),
          ],
          examples: [
            GrammarExample(
              language: CourseLanguage.korean,
              sentence: '저는 사과를 좋아해요.',
              translation: 'Tôi thích ăn táo.',
              romanization: 'jeoneun sagwareul joahaeyo.',
              illustration: 'apple_slice',
            ),
            GrammarExample(
              language: CourseLanguage.korean,
              sentence: '저는 밥을 먹어요.',
              translation: 'Tôi ăn cơm.',
              romanization: 'jeoneun babeul meogeoyo.',
              illustration: 'rice',
            ),
          ],
        ),
      );
}
