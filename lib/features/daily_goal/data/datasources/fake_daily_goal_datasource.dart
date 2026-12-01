import '../../../../shared/data/datasources/sample_learning_preview_source.dart';
import '../../domain/entities/daily_goal_content.dart';

class FakeDailyGoalDatasource
    extends SampleLearningPreviewSource<DailyGoalContent> {
  const FakeDailyGoalDatasource()
    : super(const DailyGoalContent(step: 3, totalSteps: 3));
}
