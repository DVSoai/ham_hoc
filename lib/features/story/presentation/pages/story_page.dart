import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../common/widgets/learning_widgets.dart';
import '../../../../core/base/screen/app_background.dart';
import '../../../../core/base/screen/base_app_bar.dart';
import '../../../../core/base/screen/base_scaffold.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/di/injector.dart';
import '../../../../core/theme/app_colors.dart';
import '../bloc/story_cubit.dart';

const _dialogue = [
  ('A', '사과를 좋아해요?', 'Sagwareul joahaeyo?', 'Bạn thích ăn táo không?'),
  ('B', '좋아해요.', 'Joahaeyo.', 'Tôi thích.'),
  ('A', '저는 사과를 좋아해요.', 'Jeoneun sagwareul joahaeyo.', 'Tôi thích ăn táo.'),
  ('B', '사과?', 'Sagwa?', 'Táo à?'),
];

const _storyAnswers = [
  ('Quả táo', Icons.eco_outlined),
  ('Quả cam', Icons.circle_outlined),
];

@RoutePage()
class StoryPage extends StatelessWidget {
  const StoryPage({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => sl<StoryCubit>(),
    child: BlocBuilder<StoryCubit, int?>(
      builder: (context, state) {
        final cubit = context.read<StoryCubit>();
        return LearningPreview(
          child: AppBackground(
            gradient: AppTheme.learningBackground,
            child: BaseScaffold(
              configs: BaseScaffoldConfigs(
                appBar: const BaseAppBar(customTitle: LearningBrand()),
                useSafeArea: true,
                body: LearningContent.preview(
                  const [
                    SkeletonBlock.heading,
                    SkeletonBlock.row,
                    SkeletonBlock.row,
                    SkeletonBlock.row,
                    SkeletonBlock.row,
                    SkeletonBlock.heading,
                    SkeletonBlock.pair,
                  ],
                  [
                    const LearningHeading('Ở quán cà phê'),
                    const LearningIllustration(
                      icon: Icons.local_cafe_rounded,
                      size: 72,
                    ),
                    for (final (speaker, korean, romanization, vietnamese)
                        in _dialogue)
                      LearningCard(
                        highlight: speaker == 'A',
                        padding: const EdgeInsets.all(10),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CircleAvatar(radius: 15, child: Text(speaker)),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    korean,
                                    style: Theme.of(
                                      context,
                                    ).textTheme.titleMedium,
                                  ),
                                  Text(
                                    romanization,
                                    style: const TextStyle(
                                      color: AppColors.textSecondary,
                                    ),
                                  ),
                                  Text(vietnamese),
                                ],
                              ),
                            ),
                            PronunciationButton(text: korean),
                          ],
                        ),
                      ),
                    const LearningHeading('A thích ăn gì?'),
                    for (final (index, (answer, icon)) in _storyAnswers.indexed)
                      LearningChoice(
                        label: answer,
                        icon: icon,
                        selected: state == index,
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
