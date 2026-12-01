import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../common/widgets/learning_actions.dart';
import '../../../../common/widgets/learning_widgets.dart';
import '../../../../core/base/screen/app_background.dart';
import '../../../../core/base/screen/base_app_bar.dart';
import '../../../../core/base/screen/base_scaffold.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/di/injector.dart';
import '../../../../core/router/app_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../bloc/lesson_player_cubit.dart';

const _answers = [
  ('Quả táo', Icons.eco_outlined),
  ('Quả cam', Icons.circle_outlined),
  ('Cơm', Icons.rice_bowl_outlined),
  ('Sách', Icons.menu_book_outlined),
];
const _hearts = [
  Icon(Icons.favorite, color: AppColors.error, semanticLabel: '5 tim'),
  Icon(Icons.favorite, color: AppColors.error),
  Icon(Icons.favorite, color: AppColors.error),
  Icon(Icons.favorite, color: AppColors.error),
  Icon(Icons.favorite, color: AppColors.error),
];

@RoutePage()
class LessonPlayerPage extends StatelessWidget {
  const LessonPlayerPage({super.key, this.isPlacement = false});

  final bool isPlacement;

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => sl<LessonPlayerCubit>(),
    child: BlocBuilder<LessonPlayerCubit, int?>(
      builder: (context, state) {
        final cubit = context.read<LessonPlayerCubit>();
        return LearningPreview(
          child: AppBackground(
            gradient: AppTheme.learningBackground,
            child: BaseScaffold(
              configs: BaseScaffoldConfigs(
                appBar: const BaseAppBar(customTitle: LearningBrand()),
                useSafeArea: true,
                body: LearningContent.preview(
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
                  [
                    const Row(
                      children: [
                        Expanded(
                          child: LearningProgress(
                            value: 4 / 10,
                            label: 'Câu 4 / 10',
                          ),
                        ),
                        SizedBox(width: 12),
                        ..._hearts,
                      ],
                    ),
                    const Align(
                      alignment: Alignment.centerLeft,
                      child: LearningChip('Câu 4 / 10'),
                    ),
                    const LearningHeading('사과 có nghĩa là gì?', centered: true),
                    const Center(
                      child: LearningCard(
                        highlight: true,
                        child: Column(
                          children: [
                            ExcludeSemantics(
                              child: Text('🍎', style: TextStyle(fontSize: 64)),
                            ),
                            PronunciationButton(text: '사과'),
                          ],
                        ),
                      ),
                    ),
                    for (final (index, (label, icon)) in _answers.indexed)
                      LearningChoice(
                        label: label,
                        icon: icon,
                        selected: state == index,
                        onTap: () => cubit.select(index),
                      ),
                  ],
                ),
                bottomNavigationBar: LearningFooter(
                  child: LearningPrimaryButton(
                    onPressed: state == null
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
