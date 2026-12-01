import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../../../common/widgets/learning_widgets.dart';
import '../../../../core/base/screen/app_background.dart';
import '../../../../core/base/screen/base_app_bar.dart';
import '../../../../core/base/screen/base_scaffold.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/router/app_router.dart';
import '../../../../core/theme/app_colors.dart';

@RoutePage()
class PlacementPage extends StatelessWidget {
  const PlacementPage({super.key});

  @override
  Widget build(BuildContext context) => AppBackground(
    gradient: AppTheme.learningBackground,
    child: BaseScaffold(
      configs: BaseScaffoldConfigs(
        appBar: const BaseAppBar(customTitle: LearningBrand()),
        useSafeArea: true,
        body: LearningContent([
          const LearningStep(step: 2),
          const LearningIllustration(
            icon: Icons.assignment_turned_in_rounded,
            size: 108,
          ),
          const Center(child: LearningChip('Kiểm tra trình độ')),
          const LearningHeading('Bạn đã biết một chút chưa?', centered: true),
          const Text(
            'Hãy cho chúng tôi biết trình độ hiện tại để gợi ý lộ trình học phù hợp nhất cho bạn.',
            textAlign: TextAlign.center,
          ),
          LearningCard(
            highlight: true,
            child: ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.quiz_outlined, color: AppColors.indigo),
              title: const Text('Làm bài kiểm tra'),
              subtitle: const Text('10 câu hỏi • ~2 phút'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () =>
                  context.router.push(LessonPlayerRoute(isPlacement: true)),
            ),
          ),
          LearningCard(
            child: ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.eco_outlined, color: AppColors.indigo),
              title: const Text('Tôi chưa biết gì'),
              subtitle: const Text('Bắt đầu từ L0 Nền tảng'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => context.router.push(const DailyGoalRoute()),
            ),
          ),
        ]),
      ),
    ),
  );
}
