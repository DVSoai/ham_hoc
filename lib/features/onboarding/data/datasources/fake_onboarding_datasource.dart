import '../../../../shared/data/datasources/sample_learning_preview_source.dart';
import '../../domain/entities/onboarding_content.dart';

class FakeOnboardingDatasource
    extends SampleLearningPreviewSource<OnboardingContent> {
  const FakeOnboardingDatasource()
    : super(
        const OnboardingContent(
          step: 1,
          totalSteps: 3,
          tagline: 'Học dễ hơn • Nhớ lâu hơn • Ứng dụng mỗi ngày',
        ),
      );
}
