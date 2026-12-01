import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../common/widgets/learning_actions.dart';
import '../../../../common/widgets/learning_widgets.dart';
import '../../../../core/base/screen/app_background.dart';
import '../../../../core/base/screen/base_app_bar.dart';
import '../../../../core/base/screen/base_scaffold.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/router/app_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../domain/entities/lesson_result_content.dart';

@RoutePage()
class LessonResultPage extends StatelessWidget {
  const LessonResultPage({super.key});

  @override
  Widget build(BuildContext context) => LearningPreview<LessonResultContent>(
    child: AppBackground(
      gradient: AppTheme.learningBackground,
      backgroundPainter: const LearningWaves(),
      child: BaseScaffold(
        configs: BaseScaffoldConfigs(
          appBar: const BaseAppBar(showLeading: false),
          useSafeArea: true,
          body: LearningContent<LessonResultContent>.preview(
            const [
              SkeletonBlock.logo,
              SkeletonBlock.heading,
              SkeletonBlock.row,
              SkeletonBlock.pair,
              SkeletonBlock.card,
            ],
            (data) => [
              const LearningArt('trophy', height: 160),
              const LearningHeading('Hoàn thành bài học!', centered: true),
              LearningCard(
                child: Column(
                  children: [
                    for (final task in data.tasks)
                      ListTile(
                        contentPadding: EdgeInsets.zero,
                        minTileHeight: 37,
                        leading: const Icon(
                          LucideIcons.checkCircle2,
                          color: AppColors.success,
                        ),
                        title: Text(
                          task,
                          style: const TextStyle(fontWeight: FontWeight.w700),
                        ),
                      ),
                  ],
                ),
              ),
              LearningCard(
                child: Row(
                  children: [
                    Expanded(child: _Reward('star', '+${data.xp} XP', '')),
                    Expanded(
                      child: _Reward(
                        'streak',
                        '+${data.streakDays} ngày',
                        'Streak',
                      ),
                    ),
                    Expanded(
                      child: _Reward(
                        'book_open',
                        '+${data.words} từ',
                        'Đã học',
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          bottomNavigationBar: LearningFooter<LessonResultContent>(
            child: LearningPrimaryButton(
              label: 'Tiếp tục học',
              onPressed: () => context.router.replace(const VocabularyRoute()),
            ),
          ),
        ),
      ),
    ),
  );
}

class _Reward extends StatelessWidget {
  const _Reward(this.art, this.value, this.caption);
  final String art;
  final String value;
  final String caption;

  @override
  Widget build(BuildContext context) => Column(
    children: [
      LearningArt(art, width: 38, height: 39),
      const SizedBox(height: 7),
      Text(
        value,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w800,
          color: AppColors.indigoDark,
        ),
      ),
      if (caption.isNotEmpty) Text(caption),
    ],
  );
}
