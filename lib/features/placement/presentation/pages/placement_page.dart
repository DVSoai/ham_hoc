import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../../../common/widgets/learning_widgets.dart';
import '../../../../core/base/screen/app_background.dart';
import '../../../../core/base/screen/base_app_bar.dart';
import '../../../../core/base/screen/base_scaffold.dart';
import '../../../../core/router/app_router.dart';
import '../../../../core/theme/app_colors.dart';

@RoutePage()
class PlacementPage extends StatelessWidget {
  const PlacementPage({super.key});

  @override
  Widget build(BuildContext context) => AppBackground(
    child: BaseScaffold(
      configs: BaseScaffoldConfigs(
        appBar: const BaseAppBar(title: 'Bước 2/3'),
        useSafeArea: true,
        body: LearningContent([
          const LearningProgress(value: 2 / 3, label: 'Bước 2/3'),
          const Align(
            alignment: Alignment.centerLeft,
            child: Chip(
              label: Text(
                'Kiểm tra trình độ',
                style: TextStyle(color: AppColors.indigoDark),
              ),
              backgroundColor: AppColors.indigoSoft,
            ),
          ),
          const LearningHeading('Bạn đã biết một chút chưa?'),
          const Text(
            'Hãy cho chúng tôi biết trình độ hiện tại để gợi ý lộ trình học phù hợp nhất cho bạn.',
          ),
          LearningCard(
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
              leading: const Icon(
                Icons.menu_book_outlined,
                color: AppColors.indigo,
              ),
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
