import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../../../common/widgets/learning_widgets.dart';
import '../../../../core/base/screen/app_background.dart';
import '../../../../core/base/screen/base_app_bar.dart';
import '../../../../core/base/screen/base_scaffold.dart';
import '../../../../core/router/app_router.dart';
import '../../../../core/theme/app_colors.dart';

@RoutePage()
class LessonResultPage extends StatelessWidget {
  const LessonResultPage({super.key});

  @override
  Widget build(BuildContext context) => AppBackground(
    child: BaseScaffold(
      configs: BaseScaffoldConfigs(
        appBar: const BaseAppBar(title: 'Kết quả bài'),
        useSafeArea: true,
        body: const LearningContent([
          BookLogo(size: 84),
          LearningHeading('+10 XP'),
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
          Text('Unit 1 • 2/8'),
          LearningProgress(value: 2 / 8, label: 'Tiến độ Unit 1: 2/8'),
        ]),
        bottomNavigationBar: LearningFooter(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              OutlinedButton(
                onPressed: () => context.router.replace(LessonPlayerRoute()),
                child: const Text('Ôn lại'),
              ),
              FilledButton(
                onPressed: () =>
                    context.router.replace(const VocabularyRoute()),
                child: const Text('Bài tiếp theo'),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}
