import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../../../common/widgets/learning_actions.dart';
import '../../../../common/widgets/learning_widgets.dart';
import '../../../../core/base/screen/app_background.dart';
import '../../../../core/base/screen/base_app_bar.dart';
import '../../../../core/base/screen/base_scaffold.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/router/app_router.dart';
import '../../../../core/theme/app_colors.dart';

@RoutePage()
class LessonResultPage extends StatelessWidget {
  const LessonResultPage({super.key});

  @override
  Widget build(BuildContext context) => LearningPreview(
    child: AppBackground(
      gradient: AppTheme.learningBackground,
      child: BaseScaffold(
        configs: BaseScaffoldConfigs(
          appBar: const BaseAppBar(customTitle: LearningBrand()),
          useSafeArea: true,
          body: const LearningContent.preview(
            [
              SkeletonBlock.logo,
              SkeletonBlock.heading,
              SkeletonBlock.row,
              SkeletonBlock.pair,
              SkeletonBlock.card,
            ],
            [
              LearningIllustration(
                icon: Icons.emoji_events_rounded,
                color: AppColors.xp,
                size: 108,
              ),
              LearningHeading('Hoàn thành bài học!', centered: true),
              Center(child: LearningChip('+10 XP')),
              LearningCard(
                highlight: true,
                child: ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: Icon(
                    Icons.workspace_premium_rounded,
                    color: AppColors.xp,
                  ),
                  title: Text('+15 XP perfect'),
                  subtitle: Text('Huy hiệu điểm tuyệt đối'),
                ),
              ),
              LearningCard(
                child: ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: Icon(
                    Icons.check_circle_outline,
                    color: AppColors.success,
                  ),
                  title: Text('9/10 = 90%'),
                ),
              ),
              LearningCard(
                child: ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: Icon(
                    Icons.local_fire_department_rounded,
                    color: AppColors.streak,
                  ),
                  title: Text('Streak 3 ngày'),
                ),
              ),
              LearningCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Tiến độ Unit 1 • 2/8'),
                    SizedBox(height: 8),
                    LearningProgress(
                      value: 2 / 8,
                      label: 'Tiến độ Unit 1: 2/8',
                    ),
                  ],
                ),
              ),
            ],
          ),
          bottomNavigationBar: LearningFooter(
            child: LearningButtonRow(
              secondary: LearningSecondaryButton(
                onPressed: () => context.router.replace(LessonPlayerRoute()),
                label: 'Ôn lại',
              ),
              primary: LearningPrimaryButton(
                onPressed: () =>
                    context.router.replace(const VocabularyRoute()),
                label: 'Bài tiếp theo',
              ),
            ),
          ),
        ),
      ),
    ),
  );
}
