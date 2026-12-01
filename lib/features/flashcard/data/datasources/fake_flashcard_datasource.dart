import '../../../../shared/domain/entities/course_language.dart';
import '../../../../shared/data/datasources/sample_learning_preview_source.dart';
import '../../domain/entities/flashcard_content.dart';

class FakeFlashcardDatasource
    extends SampleLearningPreviewSource<FlashcardContent> {
  const FakeFlashcardDatasource()
    : super(
        const FlashcardContent(
          language: CourseLanguage.korean,
          word: '사과',
          illustration: 'apple',
          romanization: 'sa-gwa',
          meaning: 'Quả táo',
          reviewed: 3,
          total: 12,
        ),
      );
}
