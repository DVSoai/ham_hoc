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
                    LearningHeading(data.setting),
                    const LearningIllustration(
                      icon: Icons.local_cafe_rounded,
                      size: 72,
                    ),
                    for (final line in data.dialogue)
                      LearningCard(
                        highlight: line.speaker == 'A',
                        padding: const EdgeInsets.all(10),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CircleAvatar(radius: 15, child: Text(line.speaker)),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    line.korean,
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
                            PronunciationButton(text: line.korean),
                          ],
                        ),
                      ),
                    LearningHeading(data.question),
                    for (final (index, answer) in data.answers.indexed)
                      LearningChoice(
                        label: answer.label,
                        icon: answer.icon,
                        selected: state.selectedAnswer == index,
                        onTap: () => cubit.select(index),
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
