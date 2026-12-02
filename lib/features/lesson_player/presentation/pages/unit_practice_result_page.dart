import '../../../../shared/presentation/course/course_style.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../app/router/app_router.dart';
import '../../../../common/widgets/course_reference.dart';
import '../../../../common/widgets/learning_actions.dart';
import '../../../../common/widgets/learning_widgets.dart';
import '../../../../core/base/screen/app_background.dart';
import '../../../../core/base/screen/base_scaffold.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_theme.dart';
import '../../domain/entities/lesson_player_content.dart';

@RoutePage()
class UnitPracticeResultPage extends StatelessWidget {
  const UnitPracticeResultPage({super.key, required this.result});
  final UnitPracticeResult result;

  @override
  Widget build(BuildContext context) => AppBackground(
    gradient: AppTheme.learningBackground,
    backgroundPainter: const LearningWaves(),
    child: BaseScaffold(
      configs: BaseScaffoldConfigs(
        appBar: const CourseReferenceAppBar(),
        useSafeArea: true,
        body: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            CourseFlagChip(result.course),
            LearningHeading(
              'Unit ${result.unitNumber} • ${result.unitTitle}',
              centered: true,
            ),
            const LearningArt('trophy', height: 181),
            LearningHeading(
              'Hoàn thành Unit ${result.unitNumber}!',
              centered: true,
            ),
            const SizedBox(height: 8),
            Text(
              'Tuyệt vời! Bạn đã hoàn thành bài kiểm tra cuối Unit ${result.unitNumber}.',
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 18),
            Row(
              spacing: 10,
              children: [
                Expanded(
                  child: LearningCard(
                    tint: result.course.color.withAlpha(26),
                    child: Text(
                      'Điểm số\n${result.percent} / 100',
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
                Expanded(
                  child: LearningCard(
                    tint: AppColors.indigoSoft,
                    child: Text(
                      'XP nhận được\n+${result.xp} XP',
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            LearningCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const LearningHeading('Kết quả chi tiết'),
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: const Icon(
                      LucideIcons.circleCheck,
                      color: AppColors.success,
                    ),
                    title: const Text('Số câu đúng'),
                    trailing: Text('${result.correct} / ${result.total}'),
                  ),
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: const Icon(
                      LucideIcons.circleX,
                      color: AppColors.error,
                    ),
                    title: const Text('Số câu sai'),
                    trailing: Text(
                      '${result.total - result.correct} / ${result.total}',
                    ),
                  ),
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: const Icon(
                      LucideIcons.target,
                      color: AppColors.indigo,
                    ),
                    title: const Text('Tỉ lệ chính xác'),
                    trailing: Text('${result.percent}%'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            LearningPrimaryButton(
              label: 'Tiếp tục',
              onPressed: () =>
                  context.router.replaceAll([const LearningShellRoute()]),
            ),
            const SizedBox(height: 8),
            LearningSecondaryButton(
              label: 'Ôn lại',
              onPressed: () =>
                  context.router.replace(const LessonPlayerRoute()),
            ),
          ],
        ),
      ),
    ),
  );
}
