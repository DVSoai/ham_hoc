import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../../../common/widgets/learning_widgets.dart';
import '../../../../core/base/screen/app_background.dart';
import '../../../../core/base/screen/base_app_bar.dart';
import '../../../../core/base/screen/base_scaffold.dart';
import '../../../../core/theme/app_theme.dart';
import '../widgets/horse_stroke_animation.dart';
import '../../domain/entities/writing_content.dart';

@RoutePage()
class WritingPage extends StatelessWidget {
  const WritingPage({super.key});

  @override
  Widget build(BuildContext context) => LearningPreview<WritingContent>(
    child: AppBackground(
      gradient: AppTheme.learningBackground,
      child: BaseScaffold(
        configs: BaseScaffoldConfigs(
          appBar: BaseAppBar(customTitle: LearningBrand()),
          useSafeArea: true,
          body: LearningContent<WritingContent>.preview(
            const [
              SkeletonBlock.heading,
              SkeletonBlock.caption,
              SkeletonBlock.largeCard,
              SkeletonBlock.card,
            ],
            (data) => [
              LearningHeading('Luyện viết chữ Hán ${data.character}'),
              Row(
                children: [
                  LearningChip('${data.pinyin} • ${data.meaning}'),
                  PronunciationButton(text: data.character, locale: 'zh-CN'),
                ],
              ),
              LearningCard(
                highlight: true,
                child: HorseStrokeAnimation(
                  character: data.character,
                  strokes: data.strokes,
                ),
              ),
              LearningHeading('Thứ tự nét'),
              LearningCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    for (final (index, stroke) in data.strokes.indexed) ...[
                      if (index > 0) const SizedBox(height: 12),
                      Text('${index + 1}. ${stroke.description}'),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}
