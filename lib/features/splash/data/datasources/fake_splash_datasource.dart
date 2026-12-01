import '../../../../shared/data/datasources/sample_learning_preview_source.dart';
import '../../domain/entities/splash_content.dart';

class FakeSplashDatasource extends SampleLearningPreviewSource<SplashContent> {
  const FakeSplashDatasource()
    : super(
        const SplashContent(
          tagline: 'Học dễ hơn • Nhớ lâu hơn\nỨng dụng mỗi ngày',
        ),
      );
}
