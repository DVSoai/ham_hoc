import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../common/widgets/learning_actions.dart';
import '../../../../common/widgets/learning_widgets.dart';
import '../../../../core/base/screen/app_background.dart';
import '../../../../core/base/screen/base_app_bar.dart';
import '../../../../core/base/screen/base_scaffold.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../app/router/app_router.dart';
import '../../domain/entities/placement_content.dart';
import '../../../../shared/domain/entities/learning_level.dart';
import 'placement_session_page.dart';

@RoutePage()
class PlacementPage extends StatelessWidget {
  const PlacementPage({super.key});

  @override
  Widget build(BuildContext context) => LearningPreview<PlacementContent>(
    child: AppBackground(
      gradient: AppTheme.learningBackground,
      backgroundPainter: const LearningWaves(),
      child: BaseScaffold(
        configs: BaseScaffoldConfigs(
          appBar: const BaseAppBar(customTitle: LearningBrand()),
          useSafeArea: true,
          body: LearningContent<PlacementContent>.preview(
            const [
              SkeletonBlock.progress,
              SkeletonBlock.logo,
              SkeletonBlock.heading,
              SkeletonBlock.caption,
              SkeletonBlock.card,
              SkeletonBlock.card,
            ],
            (data) => [
              LearningStep(step: data.step, totalSteps: data.totalSteps),
              const Center(
                child: LearningArt('checklist', width: 140, height: 125),
              ),
              const Center(child: LearningChip('Kiểm tra trình độ')),
              const LearningHeading(
                'Bạn đã biết một chút chưa?',
                centered: true,
              ),
              const Text(
                'Hãy cho chúng tôi biết trình độ hiện tại để gợi ý lộ trình học phù hợp nhất cho bạn.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: AppColors.textSecondary,
                  fontWeight: FontWeight.w600,
                ),
              ),
              LearningCard(
                highlight: true,
                child: LearningActionTile(
                  icon: LucideIcons.listChecks,
                  leading: const LearningArt(
                    'checklist',
                    width: 48,
                    height: 48,
                  ),
                  label: 'Làm bài kiểm tra',
                  subtitle: '${data.questions} câu hỏi • ~${data.minutes} phút',
                  onTap: () =>
                      context.router.push(const PlacementSessionRoute()),
                ),
              ),
              LearningCard(
                child: LearningActionTile(
                  icon: LucideIcons.sprout,
                  leading: const LearningArt('sprout', width: 48, height: 48),
                  label: 'Tôi chưa biết gì',
                  subtitle: 'Bắt đầu từ ${data.startingLevel}',
                  onTap: () => continueFromPlacement(context, LearningLevel.l0),
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}
