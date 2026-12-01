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
            GrammarPart(label: 'Chủ ngữ', example: 'Tôi'),
            GrammarPart(label: 'Tân ngữ', example: 'táo'),
            GrammarPart(label: 'Động từ', example: 'thích ăn'),
          ],
          examples: [
            GrammarExample(
              sentence: '저는 사과를 좋아해요.',
              translation: 'Tôi thích ăn táo.',
            ),
            GrammarExample(sentence: '저는 밥을 먹어요.', translation: 'Tôi ăn cơm.'),
          ],
        ),
      );
}
