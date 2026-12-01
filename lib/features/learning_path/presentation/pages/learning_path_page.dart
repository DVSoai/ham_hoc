import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../../../common/widgets/learning_widgets.dart';
import '../../../../core/base/screen/app_background.dart';
import '../../../../core/base/screen/base_app_bar.dart';
import '../../../../core/base/screen/base_scaffold.dart';
import '../../../../core/router/app_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_theme.dart';
import '../../domain/entities/learning_path_content.dart';

@RoutePage()
class LearningPathPage extends StatelessWidget {
  const LearningPathPage({super.key});

  @override
  Widget build(BuildContext context) => LearningPreview<LearningPathContent>(
    child: AppBackground(
      gradient: AppTheme.learningBackground,
      backgroundPainter: const LearningWaves(),
      child: BaseScaffold(
        configs: BaseScaffoldConfigs(
          appBar: const BaseAppBar(customTitle: LearningBrand()),
          useSafeArea: true,
          body: LearningContent<LearningPathContent>.preview(
            const [
              SkeletonBlock.heading,
              SkeletonBlock.row,
              SkeletonBlock.row,
              SkeletonBlock.row,
              SkeletonBlock.row,
            ],
            (data) => [
              const LearningHeading('Lộ trình học', centered: true),
              for (final unit in data.units)
                LearningCard(
                  highlight: unit.active,
                  tint: unit.active ? null : AppColors.locked.withAlpha(95),
                  child: ListTile(
                    contentPadding: EdgeInsets.zero,
                    enabled: unit.active,
                    leading: unit.active
                        ? const LearningArt('star', width: 44, height: 44)
                        : const CircleAvatar(
                            backgroundColor: AppColors.locked,
                            child: Icon(
                              Icons.lock_rounded,
                              color: AppColors.textSecondary,
                            ),
                          ),
                    title: Text(
                      'Unit ${unit.number} · ${unit.title}',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    subtitle: Text(
                      '${unit.lessons} bài học${unit.active ? ' • Đang học' : ''}',
                    ),
                    trailing: Icon(
                      unit.active
                          ? Icons.play_circle_fill_rounded
                          : Icons.lock_outline,
                      color: unit.active
                          ? AppColors.indigo
                          : AppColors.textSecondary,
                    ),
                    onTap: unit.active
                        ? () => context.router.push(LessonPlayerRoute())
                        : null,
                  ),
                ),
              const AspectRatio(
                aspectRatio: 2.4,
                child: CustomPaint(painter: LearningLandscape()),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}
