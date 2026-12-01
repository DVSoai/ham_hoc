import '../../../../shared/domain/entities/course_language.dart';
import '../../../../shared/data/datasources/sample_learning_preview_source.dart';
import '../../domain/entities/vocabulary_content.dart';

class FakeVocabularyDatasource
    extends SampleLearningPreviewSource<VocabularyContent> {
  const FakeVocabularyDatasource()
    : super(
        const VocabularyContent(
          language: CourseLanguage.korean,
          position: 1,
          total: 5,
          word: '사과',
          romanization: 'sa-gwa',
          meaning: 'Quả táo',
          illustration: 'apple_slice',
          sentence: '저는 사과를 좋아해요.',
          translation: 'Tôi thích ăn táo.',
          sentenceRomanization: 'jeoneun sagwareul joahaeyo.',
        ),
      );
}
