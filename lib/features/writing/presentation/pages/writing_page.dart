import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../../../common/widgets/learning_actions.dart';
import '../../../../common/widgets/learning_widgets.dart';
import '../../../../core/base/screen/app_background.dart';
import '../../../../core/base/screen/base_app_bar.dart';
import '../../../../core/base/screen/base_scaffold.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/app_colors.dart';
import '../widgets/horse_stroke_animation.dart';
import '../../domain/entities/writing_content.dart';

@RoutePage()
class WritingPage extends StatelessWidget {
  const WritingPage({super.key});

  @override
  Widget build(BuildContext context) => LearningPreview<WritingContent>(
    child: AppBackground(
      gradient: AppTheme.learningBackground,
      backgroundPainter: const LearningWaves(),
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
              LearningHeading(
                'Luyện viết chữ Hán ${data.character}',
                centered: true,
              ),
              Row(
                children: [
                  Expanded(
                    child: LearningProgress(
                      value: data.attempts / data.target,
                      label: 'Tiến độ luyện viết',
                    ),
                  ),
                  const SizedBox(width: 8),
                  LearningChip('${data.attempts}/${data.target}'),
                ],
              ),
              Center(
                child: LearningCard(
                  tint: AppColors.indigoSoft,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        data.character,
                        style: const TextStyle(
                          fontSize: 33,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            data.pinyin,
                            style: const TextStyle(
                              fontWeight: FontWeight.w800,
                              fontSize: 20,
                            ),
                          ),
                          Text(data.meaning),
                        ],
                      ),
                      const SizedBox(width: 12),
                      const LearningArt('horse', width: 48, height: 48),
                      PronunciationButton(
                        text: data.character,
                        locale: 'zh-CN',
                      ),
                    ],
                  ),
                ),
              ),
              LearningCard(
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
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: 6,
                      children: [
                        for (final (index, stroke) in data.strokes.indexed)
                          Expanded(
                            child: Column(
                              children: [
                                WritingStrokePreview(stroke.svgPath),
                                Text(
                                  '${index + 1}. ${stroke.description}',
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(fontSize: 12),
                                ),
                              ],
                            ),
                          ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          bottomNavigationBar: const LearningFooter<WritingContent>(
            child: LearningPrimaryButton(label: 'Viết xong', onPressed: null),
          ),
        ),
      ),
    ),
  );
}
