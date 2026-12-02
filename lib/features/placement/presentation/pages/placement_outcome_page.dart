import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../../../common/widgets/course_reference.dart';
import '../../../../common/widgets/learning_actions.dart';
import '../../../../common/widgets/learning_widgets.dart';
import '../../../../core/base/screen/app_background.dart';
import '../../../../core/base/screen/base_scaffold.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../shared/domain/entities/course.dart';
import '../../../../shared/domain/entities/learning_level.dart';
import '../../domain/entities/placement_assessment.dart';
import 'placement_session_page.dart';

@RoutePage()
class PlacementOutcomePage extends StatelessWidget {
  const PlacementOutcomePage({super.key, required this.result});
  final PlacementOutcome result;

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
            const CourseFlagChip(Course.korean),
            const LearningArt('trophy', height: 172),
            LearningHeading(
              'Trình độ của bạn: ${result.recommended.label}',
              centered: true,
            ),
            const SizedBox(height: 8),
            Text(
              result.recommended == LearningLevel.l0
                  ? 'Bạn có thể bắt đầu học từ cấp độ L0.'
                  : 'Bạn đã nắm vững kiến thức cơ bản và có thể bắt đầu học ở cấp độ ${result.recommended.label}.',
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            LearningCard(
              tint: AppColors.indigoSoft,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: 12,
                children: [
                  const LearningHeading('Kết quả kiểm tra (10 câu)'),
                  for (final group in result.groups)
                    Row(
                      spacing: 10,
                      children: [
                        LearningChip(group.level.label),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '${group.correct} / ${group.total} câu đúng',
                              ),
                              LearningProgress(
                                value: group.correct / group.total,
                                label: 'Điểm ${group.level.label}',
                              ),
                            ],
                          ),
                        ),
                        Text('${group.percentage}%'),
                      ],
                    ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            LearningPrimaryButton(
              label: 'Bắt đầu học',
              onPressed: () =>
                  continueFromPlacement(context, result.recommended),
            ),
            TextButton(
              onPressed: () => continueFromPlacement(context, LearningLevel.l0),
              child: const Text('Bắt đầu từ đầu (L0)'),
            ),
          ],
        ),
      ),
    ),
  );
}
