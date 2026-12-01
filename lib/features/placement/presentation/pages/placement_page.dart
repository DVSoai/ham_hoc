import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../../../common/widgets/learning_actions.dart';
import '../../../../common/widgets/learning_widgets.dart';
import '../../../../core/base/screen/app_background.dart';
import '../../../../core/base/screen/base_app_bar.dart';
import '../../../../core/base/screen/base_scaffold.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/router/app_router.dart';

@RoutePage()
class PlacementPage extends StatelessWidget {
  const PlacementPage({super.key});

  @override
  Widget build(BuildContext context) => LearningPreview(
    child: AppBackground(
      gradient: AppTheme.learningBackground,
      child: BaseScaffold(
        configs: BaseScaffoldConfigs(
          appBar: const BaseAppBar(customTitle: LearningBrand()),
          useSafeArea: true,
          body: LearningContent.preview(
            const [
              SkeletonBlock.progress,
              SkeletonBlock.logo,
              SkeletonBlock.heading,
              SkeletonBlock.caption,
              SkeletonBlock.card,
              SkeletonBlock.card,
            ],
            [
              const LearningStep(step: 2),
              const LearningIllustration(
                icon: Icons.assignment_turned_in_rounded,
                size: 108,
              ),
              const Center(child: LearningChip('Kiểm tra trình độ')),
              const LearningHeading(
                'Bạn đã biết một chút chưa?',
                centered: true,
              ),
              const Text(
                'Hãy cho chúng tôi biết trình độ hiện tại để gợi ý lộ trình học phù hợp nhất cho bạn.',
                textAlign: TextAlign.center,
              ),
              LearningCard(
                highlight: true,
                child: LearningActionTile(
                  icon: Icons.quiz_outlined,
                  label: 'Làm bài kiểm tra',
                  subtitle: '10 câu hỏi • ~2 phút',
                  onTap: () =>
                      context.router.push(LessonPlayerRoute(isPlacement: true)),
                ),
              ),
              LearningCard(
                child: LearningActionTile(
                  icon: Icons.eco_outlined,
                  label: 'Tôi chưa biết gì',
                  subtitle: 'Bắt đầu từ L0 Nền tảng',
                  onTap: () => context.router.push(const DailyGoalRoute()),
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}
