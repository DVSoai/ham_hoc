import '../../../../shared/data/datasources/sample_learning_preview_source.dart';
import '../../domain/entities/writing_content.dart';

class FakeWritingDatasource
    extends SampleLearningPreviewSource<WritingContent> {
  const FakeWritingDatasource()
    : super(
        const WritingContent(
          character: '马',
          attempts: 0,
          target: 5,
          pinyin: 'mǎ',
          meaning: 'Con ngựa',
          strokes: [
            WritingStroke(
              description: '横折 (héngzhé, ngang gập)',
              svgPath: 'M 40 28 L 130 28 L 121 82',
            ),
            WritingStroke(
              description: '竖折折钩 (shùzhézhégōu, sổ gập móc)',
              svgPath:
                  'M 43 52 L 35 96 L 153 96 Q 147 148 135 154 Q 129 156 119 149',
            ),
            WritingStroke(
              description: '横 (héng, ngang)',
              svgPath: 'M 18 124 L 121 124',
            ),
          ],
        ),
      );
}
