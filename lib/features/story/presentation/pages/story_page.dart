import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../common/widgets/learning_answer_option.dart';
import '../../../../common/widgets/learning_widgets.dart';
import '../../../../core/base/screen/app_background.dart';
import '../../../../core/base/screen/base_app_bar.dart';
import '../../../../core/base/screen/base_scaffold.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/app_colors.dart';
import '../bloc/story_cubit.dart';
import '../bloc/story_state.dart';
import '../../domain/entities/story_content.dart';

@RoutePage()
class StoryPage extends StatelessWidget {
  const StoryPage({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => StoryCubit(),
    child: BlocBuilder<StoryCubit, StoryState>(
      builder: (context, state) {
        final cubit = context.read<StoryCubit>();
        return LearningPreview<StoryContent>(
          child: AppBackground(
            gradient: AppTheme.learningBackground,
            backgroundPainter: const LearningWaves(),
            child: BaseScaffold(
              configs: BaseScaffoldConfigs(
                appBar: const BaseAppBar(customTitle: LearningBrand()),
                useSafeArea: true,
                body: LearningContent<StoryContent>.preview(
                  const [
                    SkeletonBlock.heading,
                    SkeletonBlock.row,
                    SkeletonBlock.row,
                    SkeletonBlock.row,
                    SkeletonBlock.row,
                    SkeletonBlock.heading,
                    SkeletonBlock.pair,
                  ],
                  (data) => [
                    LearningHeading(
                      'Hội thoại: ${data.setting}',
                      centered: true,
                    ),
                    const Center(
                      child: LearningArt('cafe', width: 190, height: 97),
                    ),
                    for (final line in data.dialogue)
                      LearningCard(
                        tint: line.speaker == 'A'
                            ? AppColors.indigoSoft
                            : AppColors.korean.withAlpha(22),
                        padding: const EdgeInsets.all(10),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ClipOval(
                              child: LearningArt(
                                line.speaker == 'A' ? 'boy' : 'story_girl',
                                width: 40,
                                height: 40,
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    line.original,
                                    style: Theme.of(
                                      context,
                                    ).textTheme.titleMedium,
                                  ),
                                  Text(
                                    line.romanization,
                                    style: const TextStyle(
                                      color: AppColors.textSecondary,
                                    ),
                                  ),
                                  Text(line.translation),
                                ],
                              ),
                            ),
                            PronunciationButton(
                              locale: coursePronunciationLocale,
                              text: line.original,
                            ),
                          ],
                        ),
                      ),
                    LearningCard(
                      tint: AppColors.indigoSoft,
                      child: Column(
                        children: [
                          LearningHeading(data.question, centered: true),
                          const SizedBox(height: 10),
                          Row(
                            spacing: 8,
                            children: [
                              for (final (index, answer)
                                  in data.answers.indexed)
                                Expanded(
                                  child: LearningChoice(
                                    label: answer.label,
                                    icon: answer.icon,
                                    leading: LearningArt(
                                      answer.art,
                                      width: 22,
                                      height: 22,
                                    ),
                                    selected: state.selectedAnswer == index,
                                    onTap: () => cubit.select(index),
                                  ),
                                ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    ),
  );
}
