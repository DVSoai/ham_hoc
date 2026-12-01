import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../common/widgets/learning_actions.dart';
import '../../../../common/widgets/learning_answer_option.dart';
import '../../../../common/widgets/learning_widgets.dart';
import '../../../../core/base/screen/app_background.dart';
import '../../../../core/base/screen/base_app_bar.dart';
import '../../../../core/base/screen/base_scaffold.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/router/app_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../bloc/lesson_player_cubit.dart';
import '../bloc/lesson_player_state.dart';
import '../../domain/entities/lesson_player_content.dart';

@RoutePage()
class LessonPlayerPage extends StatelessWidget {
  const LessonPlayerPage({super.key, this.isPlacement = false});

  final bool isPlacement;

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => LessonPlayerCubit(),
    child: BlocBuilder<LessonPlayerCubit, LessonPlayerState>(
      builder: (context, state) {
        final cubit = context.read<LessonPlayerCubit>();
        return LearningPreview<LessonPlayerContent>(
          child: AppBackground(
            gradient: AppTheme.learningBackground,
            child: BaseScaffold(
              configs: BaseScaffoldConfigs(
                appBar: const BaseAppBar(customTitle: LearningBrand()),
                useSafeArea: true,
                body: LearningContent<LessonPlayerContent>.preview(
                  const [
                    SkeletonBlock.progress,
                    SkeletonBlock.caption,
                    SkeletonBlock.heading,
                    SkeletonBlock.card,
                    SkeletonBlock.row,
                    SkeletonBlock.row,
                    SkeletonBlock.row,
                    SkeletonBlock.row,
                  ],
                  (data) => [
                    Row(
                      children: [
                        Expanded(
                          child: LearningProgress(
                            value: data.number / data.total,
                            label: 'Câu ${data.number} / ${data.total}',
                          ),
                        ),
                        SizedBox(width: 12),
                        for (var i = 0; i < data.hearts; i++)
                          Icon(
                            Icons.favorite,
                            color: AppColors.error,
                            semanticLabel: i == 0 ? '${data.hearts} tim' : null,
                          ),
                      ],
                    ),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: LearningChip('Câu ${data.number} / ${data.total}'),
                    ),
                    LearningHeading(data.question, centered: true),
                    Center(
                      child: LearningCard(
                        highlight: true,
                        child: Column(
                          children: [
                            ExcludeSemantics(
                              child: Text(
                                data.illustration,
                                style: const TextStyle(fontSize: 64),
                              ),
                            ),
                            PronunciationButton(text: data.word),
                          ],
                        ),
                      ),
                    ),
                    for (final (index, answer) in data.answers.indexed)
                      LearningChoice(
                        label: answer.label,
                        icon: answer.icon,
                        selected: state.selectedAnswer == index,
                        onTap: () => cubit.select(index),
                      ),
                  ],
                ),
                bottomNavigationBar: LearningFooter<LessonPlayerContent>(
                  child: LearningPrimaryButton(
                    onPressed: state.selectedAnswer == null
                        ? null
                        : () {
                            if (isPlacement) {
                              context.router.replace(const DailyGoalRoute());
                            } else {
                              context.router.replace(const LessonResultRoute());
                            }
                          },
                    label: 'Kiểm tra',
                  ),
                ),
              ),
            ),
          ),
        );
      },
    ),
  );
}
