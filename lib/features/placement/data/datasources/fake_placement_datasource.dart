import '../../../../shared/data/datasources/sample_learning_preview_source.dart';
import '../../domain/entities/placement_content.dart';

class FakePlacementDatasource
    extends SampleLearningPreviewSource<PlacementContent> {
  const FakePlacementDatasource()
    : super(
        const PlacementContent(
          step: 2,
          totalSteps: 3,
          questions: 10,
          minutes: 2,
          startingLevel: 'L0 Nền tảng',
        ),
      );
}
