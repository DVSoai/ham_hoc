import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../../../common/widgets/learning_widgets.dart';
import '../../../../core/base/screen/app_background.dart';
import '../../../../core/base/screen/base_app_bar.dart';
import '../../../../core/base/screen/base_scaffold.dart';
import '../../../../core/theme/app_theme.dart';
import '../widgets/horse_stroke_animation.dart';

@RoutePage()
class WritingPage extends StatelessWidget {
  const WritingPage({super.key});

  @override
  Widget build(BuildContext context) => const LearningPreview(
    child: AppBackground(
      gradient: AppTheme.learningBackground,
      child: BaseScaffold(
        configs: BaseScaffoldConfigs(
          appBar: BaseAppBar(customTitle: LearningBrand()),
          useSafeArea: true,
          body: LearningContent.preview(
            [
              SkeletonBlock.heading,
              SkeletonBlock.caption,
              SkeletonBlock.largeCard,
              SkeletonBlock.card,
            ],
            [
              LearningHeading('Luyện viết chữ Hán 马'),
              Row(
                children: [
                  LearningChip('mǎ • Con ngựa'),
                  PronunciationButton(text: '马', locale: 'zh-CN'),
                ],
              ),
              LearningCard(highlight: true, child: HorseStrokeAnimation()),
              LearningHeading('Thứ tự nét'),
              LearningCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('1. 横折 (héngzhé, ngang gập)'),
                    SizedBox(height: 12),
                    Text('2. 竖折折钩 (shùzhézhégōu, sổ gập móc)'),
                    SizedBox(height: 12),
                    Text('3. 横 (héng, ngang)'),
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
