import '../../../../shared/data/datasources/sample_learning_preview_source.dart';
import '../../domain/entities/learning_path_content.dart';

class FakeLearningPathDatasource
    extends SampleLearningPreviewSource<LearningPathContent> {
  const FakeLearningPathDatasource()
    : super(
        const LearningPathContent(
          units: [
            LearningUnit(
              number: 1,
              title: 'Làm quen',
              lessons: 5,
              active: true,
            ),
            LearningUnit(number: 2, title: 'Gia đình', lessons: 5),
            LearningUnit(number: 3, title: 'Cuộc sống hàng ngày', lessons: 5),
            LearningUnit(number: 4, title: 'Ăn uống', lessons: 5),
          ],
        ),
      );
}
